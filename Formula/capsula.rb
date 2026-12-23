# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.30"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a457-b207-7711-a885-5f1e1769e379/capsula-darwin-arm64"
      sha256 "eee63684780899cfe05d4f5a9d6cb2c3e1f40afeafadf12334e463f8ee6346a0"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a457-ae24-7a83-87a1-a2a566c338ef/capsula-darwin-amd64"
      sha256 "df00670ccd4a27806e244a5728cf6b18505bccc6a8af177b7ccd529e196e2ed3"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a457-bc04-75d9-ae47-b64aea3ab47b/capsula-linux-arm64"
      sha256 "75a38505f97e2a5f58870ddf602f94a8226f571399f185b444bae9a37ad6a05b"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a457-b5b2-703c-91ee-0bae67d7c1cc/capsula-linux-amd64"
      sha256 "0ffd13db6d72234104d589f5340cdf42ad120816bafba93dc181f93b2205ddfe"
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
