# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a24305-5953-7566-b2e6-137cf59e26a1/capsula-darwin-arm64"
      sha256 "5107513b2a9107962621a4c431d735f5f1ac274ade0c661ff37d22ab798c0046"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a24305-5486-7374-ab6a-3e04dbe5caed/capsula-darwin-amd64"
      sha256 "e70d72b40321ff80aada270a530ab360b3dd326598bb2ee8fe7da49f2ff7cfd1"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a24305-63e4-73eb-8646-5ed9889b37bb/capsula-linux-arm64"
      sha256 "d9ebc687bb580ef414c98cea3c29fb32fc2eab09ccbe56780e3730a9bf063ab3"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a24305-5dc8-7caa-a900-970b2953b770/capsula-linux-amd64"
      sha256 "d0b0b16fc4a0279c59fc3f5968258fb0798c90d2731f315f7e579a1a45b3850f"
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
