# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a521-c42e-777f-ac54-1404e9785600/capsula-darwin-arm64"
      sha256 "56b3c20e9ef25f5eb924d2d8fcca51b6da55220177d4e5314b34553f9a4feeaa"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a521-c0c5-7cb2-8a6d-c2cc1e480d0d/capsula-darwin-amd64"
      sha256 "bf8e68f435447ddb8afca21ec602d91f5985a5dd0de7922e55af846da2c92ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a521-ce45-7a53-b86d-21a23a626580/capsula-linux-arm64"
      sha256 "ea6ff687d1c47d69a02389216feaf2f126a272ed8d123193090ebef3481b4acb"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a521-c9cf-7a1e-9dab-91c682b57a87/capsula-linux-amd64"
      sha256 "e273e2803463feba54e12dcf6787a6e665450c8f742000e87bdcce113f81ddfe"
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
