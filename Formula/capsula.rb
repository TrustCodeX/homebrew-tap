# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.17.2"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a264d3-d759-7ba3-a39c-40771f587e54/capsula-darwin-arm64"
      sha256 "7deb638c9f1ea832e96deacdd0db324794f1ce6aa82b9da3afbdb5cf47cce141"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a264d3-d2ab-7895-8adf-98a6eaf9b252/capsula-darwin-amd64"
      sha256 "0515d65d3fb507c959a02ba60030f60e06f2919b65b4971066fbaf71ade11819"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a264d3-e45d-7181-a27b-a0ecf1560835/capsula-linux-arm64"
      sha256 "e1849407bfac444652e7786f0464ba020470f5156febee131bd83816c4aa7cee"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a264d3-dbcf-700c-bcb3-b312086c2919/capsula-linux-amd64"
      sha256 "14fec0aebde5663ccd85c6ceaecd0a1cfd2cb0a23b48c970796985b550d34152"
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
