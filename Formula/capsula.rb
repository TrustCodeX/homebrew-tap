# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a217f0-3557-7107-944d-62a645e4af32/capsula-darwin-arm64"
      sha256 "7def6b2d319ac962e343674d252a97541cf862a43cc22e7ddb5147a72058df63"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a217f0-2ee4-780a-820a-11acc990d440/capsula-darwin-amd64"
      sha256 "d96cdebb9451088137a26326e3664959e3bcac12faef9c2b8f650cc6602fce44"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a217f0-446e-7343-824b-0d5bd939bd82/capsula-linux-arm64"
      sha256 "f96635c12192e4929085e337afd24a3e951b25ca14423fb2e1aa82693e0dc699"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a217f0-3bd1-7356-9ca8-8d4cfb5b044d/capsula-linux-amd64"
      sha256 "523d8ec68bb954f511db0c2050474cb38471fbf97064412bba4f2898d35437a2"
    end
  end

  def install
    exe = File.exist?("capsula") ? "capsula" : Dir["*"].first
    bin.install exe => "capsula"
  end

  test do
    assert_predicate bin/"capsula", :executable?
  end
end
