# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2421e-5426-72f1-a47f-091db2592540/capsula-darwin-arm64"
      sha256 "f1f8d024e002594e7e5a785b6dc2d681103a492c966c6e84ce6cfc3ae29b7c05"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2421e-505d-7850-8968-edb1f8eedba9/capsula-darwin-amd64"
      sha256 "f4c5df8efff099eed14467ab31f3feab3fa089b1d8e6cbe53586197ea26e6027"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2421e-5c85-7037-8b90-1d7ffd5a7f8c/capsula-linux-arm64"
      sha256 "2b3d1438c01086bf432f169715e2a25f93d48cd0aebc8bebf93d8a71e16f25df"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2421e-58b5-7645-bd1f-a1e5e215d855/capsula-linux-amd64"
      sha256 "577160665dbef9f6d729ced2342b4f66bd3046f0f59ae14bdd613eaf9e71c421"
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
