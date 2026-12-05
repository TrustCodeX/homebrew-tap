# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.11.1"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a245ec-3d81-710b-bc3d-5ae91a40dd0e/capsula-darwin-arm64"
      sha256 "6ae9ca320ea236e8123a968ddf1b155ae9ee9b376e0487bd9bb4405c742b9bd5"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a245ec-3a11-7041-8867-0ebd8aa1ef16/capsula-darwin-amd64"
      sha256 "3aacfd3f9b7123d80c62e95e7a2d69cbe59c384e62d1480cf9557f885b8a4f4f"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a245ec-4409-7a33-a9f6-6eecfeaf7c26/capsula-linux-arm64"
      sha256 "02758266514e77f953c47c28b62efcd4bfdcd856fdab0ce9777e7898c5319d83"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a245ec-40e9-7797-a9a1-5880462a3c6a/capsula-linux-amd64"
      sha256 "6b9ad43f93ac9a904be6a968131f4b1bc9c1a0ea4634ee1bac1bc8af1086ad06"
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
