# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.13"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a267c1-e06b-7d2d-89b8-158db1fd9122/capsula-darwin-arm64"
      sha256 "ba9d88477b1ca8e963f7ea3ae03ecf9984ac975bbefb341b244a34029449bc34"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a267c1-d882-7156-96f7-0db7c1b7676c/capsula-darwin-amd64"
      sha256 "2f37e04e61940986f14aa8f1510dc37b558d13b8a9d333b46c4bfd7d61f96633"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a267c1-e995-7a2f-87ef-627d9eba18d7/capsula-linux-arm64"
      sha256 "edf350df9070969c0fe38ce8d65d1b5b6b5216e659789fc35ec5dfb2b1006eb6"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a267c1-e4fa-79a7-9935-bbcbf6312a22/capsula-linux-amd64"
      sha256 "5ae3bf8ede1995098dcf66d1db5822456eb27e8699043ad6b751296aba44fdd8"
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
