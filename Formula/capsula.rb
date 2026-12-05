# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.12.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a246d1-6d03-759e-a6d1-b3efb4a874ad/capsula-darwin-arm64"
      sha256 "b3f6c5be4c809b1776008c2ecc1707377a3f415988abaf128f75c88d9bb26276"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a246d1-6890-7305-98ef-0b9e9244b7b1/capsula-darwin-amd64"
      sha256 "d87cf2fda0f41f3d534ecec8ae2f2d1e9034c73b83119e7dc1a5f30b664c680c"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a246d1-7490-786f-9908-a836d3b30ec3/capsula-linux-arm64"
      sha256 "81a6068fea289cd489f88bcc5194e238a73334580b8cc8892bf8db14adb39eef"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a246d1-70e4-7ddb-9b4f-9756902bd0df/capsula-linux-amd64"
      sha256 "dc93a1459f0a432dd9b001034bd4d524ee0e19b435056e89b7e2da25fa32898c"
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
