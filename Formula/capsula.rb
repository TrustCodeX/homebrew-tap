# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.21.2"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a874-8bc8-7d7c-94bb-9a916ceade64/capsula-darwin-arm64"
      sha256 "67178c253fc4ca304a6d43ffddfaa1b609a9d9c4633eb8927cfdf412f651f3a7"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a874-8761-7d31-934d-e72ed6023ffa/capsula-darwin-amd64"
      sha256 "7ebd1648a424a78c6790efb2e7e574874f314dc0804e53f2cd1478d7c2ef5214"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a874-95a4-78df-a01f-5dd3ba09c19e/capsula-linux-arm64"
      sha256 "fcbbe30e27c2a2b3019a49a38c363ee75dc59096602dcf650479a4049eefaba1"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a874-9212-7924-8c1c-b91e927b3065/capsula-linux-amd64"
      sha256 "386e19881b6ef29acbcdea6108dadb246ff7a825b528c3fa9a1828edc2d4dcce"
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
