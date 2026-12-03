#!/usr/bin/env python3
"""Writes this tap from what the store says it holds.

Cápsula, TrustCode's app store, answers GET /brew/tap.json with every public
app this tap carries: a cask for an app with a DMG or a zipped .app, a formula
for an app with a command for macOS (and Linux, for Homebrew on Linux), each
with its version, files and SHA-256. This script turns that
into Formula/<name>.rb and Casks/<name>.rb, and removes what the store no
longer lists. Nothing in Formula/ or Casks/ is edited by hand.

What only a Mac can read comes from the cask's file itself: the script
downloads a file it has not seen, checks its SHA-256, mounts a DMG read-only
or unpacks a zipped .app, and reads the app at its root: the bundle's name
(the cask's `app`), LSMinimumSystemVersion (`depends_on macos:`), Sparkle
(`auto_updates true`) and Gatekeeper's verdict (a caveat when it refuses).
What it read is kept in .sync/apps.json by the file's SHA-256, so a file is
read once.

    python3 bin/sync.py            # against https://store.trustcode.me
    CAPSULA_STORE=http://127.0.0.1:8080 python3 bin/sync.py

Standard library only. Exit status: 0 when the tap matches the store, 1 when
something could not be read; the files of what could be read are written.
"""

import hashlib
import json
import os
import plistlib
import re
import ssl
import subprocess
import sys
import tempfile
import unicodedata
import urllib.error
import urllib.request

STORE = os.environ.get("CAPSULA_STORE", "https://store.trustcode.me").rstrip("/")
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FACTS = os.path.join(ROOT, ".sync", "apps.json")
HEADER = "# Written by bin/sync.py from {store}/brew/tap.json: do not edit by hand.\n"

# macOS majors as Homebrew names them in `depends_on macos:`.
MACOS = {11: "big_sur", 12: "monterey", 13: "ventura", 14: "sonoma", 15: "sequoia", 26: "tahoe"}

# The kinds of file a cask is made from, as tap.json names them, and the name
# each is saved under to be read.
CASK_FILES = {"dmg": "image.dmg", "app": "app.zip"}

# python.org's Python for macOS has no CA bundle of its own until its
# "Install Certificates" step runs, and every download then fails; macOS keeps
# its own at /etc/ssl/cert.pem. SSL_CERT_FILE still wins.
CAFILE = os.environ.get("SSL_CERT_FILE") or "/etc/ssl/cert.pem"
TLS = ssl.create_default_context(cafile=CAFILE if os.path.exists(CAFILE) else None)


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": "homebrew-tap-sync"})
    with urllib.request.urlopen(req, timeout=60, context=TLS) as r:
        return r.read()


def ruby(s):
    """A Ruby double-quoted string literal of s, with no interpolation."""
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("#{", "\\#{")
    return '"' + "".join(ch if ch >= " " else " " for ch in s) + '"'


# What `brew style` asks of a desc (Library/Homebrew/rubocops/shared/desc_helper.rb).
PLATFORM = re.compile(r"\b(macOS|Mac(?: ?OS(?: ?X)?)?|OS ?X)(?! virtual machines?)\b", re.I)
SYSTEMS = r"(?:macOS|Mac(?: ?OS(?: ?X)?)?|OS ?X|Windows|Linux)"
SYSTEMS_CLAUSE = re.compile(r"[\s,]+(?:for|para)\s+" + SYSTEMS + r"(?:\s*(?:,|and|e|&|/)\s*" + SYSTEMS + r")*$", re.I)
FORMULA_DESC = "Command-line tool published in the Cápsula store"


def describe(entry, kind):
    """The app's tagline as the desc `brew style` accepts, or None when it
    cannot be one: one line of at most 80 characters, no leading article,
    symbol or trailing full stop, not starting with the name, and, in a cask,
    not naming the platform ("for Mac, Windows and Linux" at the end goes)."""
    d = "".join(c for c in entry.get("desc") or "" if unicodedata.category(c) != "So")
    d = " ".join(d.split())
    d = re.sub(r"([cC])ommand ?line", r"\1ommand-line", d)
    d = re.sub(r"^(?:the|an?)\s+", "", d, flags=re.I)
    if not d.endswith("etc."):
        d = d.rstrip(". ")
    if kind == "cask":
        d = SYSTEMS_CLAUSE.sub("", d)
        m = PLATFORM.search(d)
        if m and m.group(1) != "MAC":
            return None
    if len(d) > 80:
        d = d[:80].rsplit(" ", 1)[0].rstrip(",;: ")
    if d and d[0].islower() and d.split()[0] not in ("iOS", "iPhone", "macOS"):
        d = d[0].upper() + d[1:]
    name = entry["name"].replace("-", "")
    if re.match(r"[\s\-]?".join(map(re.escape, name)) + r"\b", d, re.I):
        return None
    return d or None


def class_name(name):
    """The Ruby class Homebrew expects for a formula name."""
    return "".join(part[:1].upper() + part[1:] for part in re.split(r"[-_.]", name) if part)


def by_arch(files, os_name):
    return {f["arch"]: f for f in files if f["os"] == os_name}


def blocks(files, indent, body):
    """The url and sha256 of one system's files, for arm and for intel: a
    formula takes them only there, so a universal build is named in both."""
    pad = " " * indent
    out = ""
    for arch, block in (("arm64", "on_arm"), ("x86_64", "on_intel")):
        f = files.get(arch) or files.get("universal")
        if f:
            out += f"{pad}{block} do\n{body(f, pad + '  ')}{pad}end\n"
    return out


def formula(entry):
    name = entry["name"]
    url = lambda f, pad: f"{pad}url {ruby(f['url'])}\n{pad}sha256 {ruby(f['sha256'])}\n"
    text = HEADER.format(store=STORE)
    text += f"class {class_name(name)} < Formula\n"
    text += f"  desc {ruby(describe(entry, 'formula') or FORMULA_DESC)}\n"
    text += f"  homepage {ruby(entry['homepage'])}\n"
    text += f"  version {ruby(entry['version'])}\n"
    for os_name, block in (("macos", "on_macos"), ("linux", "on_linux")):
        files = by_arch(entry["files"], os_name)
        if files:
            text += f"\n  {block} do\n{blocks(files, 4, url)}  end\n"
    # A bare executable arrives under its file's name; an archive holds one
    # named after the app, as the store's installer expects.
    text += f"""
  def install
    exe = File.exist?({ruby(name)}) ? {ruby(name)} : Dir["*"].first
    bin.install exe => {ruby(name)}
  end

  test do
    assert_predicate bin/{ruby(name)}, :executable?
  end
end
"""
    return text


def cask(entry, facts):
    """A cask, its stanzas in the order and groups `brew style` expects."""
    files = by_arch(entry["files"], "macos")
    title = entry.get("title") or entry["name"]
    text = HEADER.format(store=STORE)
    text += f"cask {ruby(entry['name'])} do\n"
    text += f"  version {ruby(entry['version'])}\n"
    one = files.get("universal") or (next(iter(files.values())) if len(files) == 1 else None)
    if one:
        text += f"  sha256 {ruby(one['sha256'])}\n\n  url {ruby(one['url'])}\n"
    else:
        text += "\n"
        for arch, block in (("arm64", "on_arm"), ("x86_64", "on_intel")):
            f = files[arch]
            text += f"  {block} do\n    sha256 {ruby(f['sha256'])}\n\n    url {ruby(f['url'])}\n  end\n"
        text += "\n"
    text += f"  name {ruby(title)}\n"
    desc = describe(entry, "cask")
    if desc:
        text += f"  desc {ruby(desc)}\n"
    text += f"  homepage {ruby(entry['homepage'])}\n"
    extra = ""
    if all(f["sparkle"] for f in facts):
        extra += "  auto_updates true\n"
    if "universal" not in files and len(files) == 1:
        extra += f"  depends_on arch: :{'arm64' if 'arm64' in files else 'x86_64'}\n"
    majors = [f["min_macos"] for f in facts if f["min_macos"]]
    if majors and min(majors) in MACOS:
        extra += f"  depends_on macos: :{MACOS[min(majors)]}\n"
    if extra:
        text += "\n" + extra
    text += f"\n  app {ruby(facts[0]['app'])}\n"
    if not all(f["notarized"] for f in facts):
        text += f"""
  caveats <<~EOS
    {title} is not notarized by Apple: the first time it opens, macOS asks to
    allow it in System Settings, Privacy & Security, Open Anyway.
  EOS
"""
    return text + "end\n"


def download(f, path):
    """Saves the file f names at path, and refuses bytes the store did not
    publish."""
    req = urllib.request.Request(f["url"], headers={"User-Agent": "homebrew-tap-sync"})
    with urllib.request.urlopen(req, timeout=600, context=TLS) as r, open(path, "wb") as out:
        h = hashlib.sha256()
        while chunk := r.read(1 << 20):
            h.update(chunk)
            out.write(chunk)
    if h.hexdigest() != f["sha256"]:
        raise ValueError(f"{f['url']} has SHA-256 {h.hexdigest()}, the store says {f['sha256']}")


def read_bundle(f, root):
    """What the one app at root says: the name the cask installs it by, the
    oldest macOS it runs on, whether it updates itself, and Gatekeeper's
    verdict."""
    apps = sorted(n for n in os.listdir(root) if n.endswith(".app") and not os.path.islink(os.path.join(root, n)))
    if len(apps) != 1:
        raise ValueError(f"{f['url']} holds {len(apps)} apps at its root, not one")
    app = os.path.join(root, apps[0])
    with open(os.path.join(app, "Contents", "Info.plist"), "rb") as p:
        info = plistlib.load(p)
    min_os = str(info.get("LSMinimumSystemVersion", ""))
    sparkle = "SUFeedURL" in info or os.path.isdir(os.path.join(app, "Contents", "Frameworks", "Sparkle.framework"))
    gate = subprocess.run(["spctl", "--assess", "--type", "execute", app], capture_output=True)
    return {
        "app": apps[0],
        "min_macos": int(min_os.split(".")[0]) if min_os.split(".")[0].isdigit() else None,
        "sparkle": sparkle,
        "notarized": gate.returncode == 0,
    }


def read_app(f):
    """What the app in a cask's file says, read from the file itself: a DMG is
    mounted, a zipped .app unpacked."""
    kind = f.get("kind")
    if kind not in CASK_FILES:
        raise ValueError(f"{f['url']} is a {kind!r} file, and a cask is made from a DMG or a zipped .app")
    with tempfile.TemporaryDirectory() as tmp:
        path = os.path.join(tmp, CASK_FILES[kind])
        download(f, path)
        root = os.path.join(tmp, "root")
        os.mkdir(root)
        if kind == "app":
            # ditto keeps the bundle's symbolic links, and puts back the
            # extended attributes `ditto -c -k --sequesterRsrc` set aside in
            # __MACOSX; Python's zipfile keeps neither.
            subprocess.run(["ditto", "-x", "-k", path, root], check=True, capture_output=True)
            return read_bundle(f, root)
        subprocess.run(["hdiutil", "attach", "-nobrowse", "-readonly", "-noautoopen", "-mountpoint", root, path],
                       check=True, capture_output=True)
        try:
            return read_bundle(f, root)
        finally:
            subprocess.run(["hdiutil", "detach", root, "-force"], capture_output=True)


def main():
    try:
        tap = json.loads(fetch(STORE + "/brew/tap.json"))
    except urllib.error.HTTPError as e:
        if e.code == 404:
            print(f"{STORE} does not say what the tap holds yet: nothing to do.")
            return 0
        raise
    try:
        with open(FACTS) as fh:
            facts = json.load(fh)
    except FileNotFoundError:
        facts = {}

    failed = False
    wanted = set()
    for entry in tap.get("formulae", []):
        path = os.path.join("Formula", entry["name"] + ".rb")
        wanted.add(path)
        write(path, formula(entry))
    for entry in tap.get("casks", []):
        path = os.path.join("Casks", entry["name"] + ".rb")
        wanted.add(path)
        files = [f for f in entry["files"] if f["os"] == "macos"]
        try:
            for f in files:
                if f["sha256"] not in facts:
                    print(f"reading {f['url']}")
                    facts[f["sha256"]] = read_app(f)
            write(path, cask(entry, [facts[f["sha256"]] for f in files]))
        except (ValueError, OSError, subprocess.CalledProcessError, urllib.error.URLError) as e:
            print(f"{entry['name']}: {e}", file=sys.stderr)
            failed = True
            if os.path.exists(os.path.join(ROOT, path)):
                wanted.add(path)  # keep the last good cask

    for folder in ("Formula", "Casks"):
        for name in sorted(os.listdir(os.path.join(ROOT, folder))) if os.path.isdir(os.path.join(ROOT, folder)) else []:
            path = os.path.join(folder, name)
            if name.endswith(".rb") and path not in wanted:
                print(f"removing {path}: the store no longer lists it")
                os.remove(os.path.join(ROOT, path))

    # Only the files the tap still names are remembered.
    named = {f["sha256"] for e in tap.get("casks", []) for f in e["files"]}
    os.makedirs(os.path.dirname(FACTS), exist_ok=True)
    with open(FACTS, "w") as fh:
        json.dump({k: v for k, v in sorted(facts.items()) if k in named}, fh, indent=2, sort_keys=True)
        fh.write("\n")
    return 1 if failed else 0


def write(path, text):
    full = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    old = open(full).read() if os.path.exists(full) else None
    if old != text:
        with open(full, "w") as fh:
            fh.write(text)
        print(f"wrote {path}")


if __name__ == "__main__":
    sys.exit(main())
