# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a217c7-d5c3-7ca1-afe0-970e3ead2c4b/capsula-darwin-arm64"
      sha256 "835686e69a4b8c29746a2c9b3407664581482e97057f71fbadc574c62a38a7be"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a217c7-cf49-7b23-aa92-2c2cde5707d3/capsula-darwin-amd64"
      sha256 "42900b4f5e4a8acb9dc982590da34d36fa09fbc80d86e9cf4f54ed36a64f1492"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a217c7-dfea-7be6-a497-7d699f70e1d8/capsula-linux-arm64"
      sha256 "5e63f20490f0fc4c5e15d479936543e01a023e209879881fb91b03fd106d156b"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a217c7-da43-7834-ac66-696ce5d843ce/capsula-linux-amd64"
      sha256 "f4699f9557e11c1954210acae9ac7526f80690bc3acabe1501f33a824a717c16"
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
