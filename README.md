# TrustCode's Homebrew tap

The public apps of [Cápsula](https://store.trustcode.me), TrustCode's app store, for
[Homebrew](https://brew.sh): a cask for each desktop app with a DMG or a zipped `.app`, a formula
for each command-line tool.

```bash
brew tap trustcodex/tap
brew trust trustcodex/tap
brew install trustcodex/tap/capsula
brew install --cask trustcodex/tap/pendown
```

`brew trust` is what Homebrew 6 and later ask before loading a tap that is not Homebrew's own. The
names are written in full so that a formula of Homebrew's own with the same name never answers
instead. `brew upgrade` brings the new versions. https://store.trustcode.me/setup has the same steps,
and each app's page in the store has its own line.

An app that is not notarized by Apple installs, and macOS asks to allow it the first time it opens,
in System Settings, Privacy & Security, Open Anyway. Its cask says so when it installs.

## How it is kept

Nothing in `Formula/` or `Casks/` is edited by hand. The store says what this tap holds at
https://store.trustcode.me/brew/tap.json: its public apps, on the stable channel. Every hour,
[the sync workflow](.github/workflows/sync.yml) runs [`bin/sync.py`](bin/sync.py) on a macOS runner:
it writes the formulae and casks from that list, reads what only the app's own file says, mounting
a DMG or unpacking a zipped `.app` (the app's name, the oldest macOS it runs on, whether it updates
itself through Sparkle, whether Gatekeeper accepts it), installs what changed to check it, and
commits. `.sync/apps.json` remembers what each file said, by its SHA-256, so a file is read once.

Every download goes to the store, which hands out the file it published, with the SHA-256 the
formula or cask names.
