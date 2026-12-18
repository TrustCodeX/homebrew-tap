# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.29"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a28a1d-771a-70ea-918b-8207d7c9bd62/capsula-darwin-arm64"
      sha256 "70d502fd6565dd24121440aedc49b77055db3f0af83a1754fdecd2ea5d8cbe43"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a28a1d-737e-779d-93a6-738c34f16fe1/capsula-darwin-amd64"
      sha256 "a3201caed87cd244c1842716749c19035bf2808b16c282da15069e6c9514fd82"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a28a1d-7f36-79c7-97e1-b7d43c512c8f/capsula-linux-arm64"
      sha256 "9e733d974c11eb6086d00a2d20a3c6fc9625dbff2c022ad0f31d839baa3853d4"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a28a1d-7ab1-7cd1-b21c-18ad04efdcfb/capsula-linux-amd64"
      sha256 "b5949bc891ef423271fde74ba09fd99ebb76a450301bb3911b141baa3f68cd3c"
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
