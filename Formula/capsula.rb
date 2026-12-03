# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.8.1"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a23c64-7b5f-7048-a7d7-5a3581aaa95a/capsula-darwin-arm64"
      sha256 "d6b9db680ef310985ff39d887498b2d44685104c39139ece257f545ddf8a2eb6"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a23c64-751a-77aa-a1ce-c643749fb2c3/capsula-darwin-amd64"
      sha256 "ef09c7bb23ab5e4b30402c744ab88251bd152697ca7bd510fdd0b1c238476e3e"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a23c64-82fb-75c0-bf53-7f1acee790f5/capsula-linux-arm64"
      sha256 "5b0aa7ff42e7d56047635561e88e6a13ac51c5bfe4fd014adc2b4d199a7385a3"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a23c64-7f89-7d16-a41a-29f9cff7b2c8/capsula-linux-amd64"
      sha256 "540d7247d3f1f2f213c1a007437c3ef0cfe5104c510b5a349abec270742f7cb6"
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
