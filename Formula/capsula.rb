# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.23"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a27580-aeee-7835-a069-ba0dd8dfbc33/capsula-darwin-arm64"
      sha256 "7ec08ad749f25e74d36b5a4946a6eda655f6c2f88ab7db9f277f4fffe0dd1167"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a27580-abbc-7b75-815e-6a32b4f45390/capsula-darwin-amd64"
      sha256 "b7b109c41cf858090fa542de60b05bbd87c999da919b520858503af15754aecb"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a27580-b7e6-76c2-b437-a78158f55e6d/capsula-linux-arm64"
      sha256 "6f187cc6bfb636e6ad7e454971e4b52555a3a1c460be696d4599f11644f54076"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a27580-b410-73dc-ad6d-753cbe755af5/capsula-linux-amd64"
      sha256 "9fe68980454e5cf29a5164211dcd2131d45720f91629f34c6d363cd1e20588ed"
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
