# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.28"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a27f85-33ee-726e-a859-d1adb8b1d407/capsula-darwin-arm64"
      sha256 "a54cab3f46d14f02281ea28b9053ba8f34567a1b52fc4f3b301135c67a818b96"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a27f85-2e37-7624-b4f0-b78ec4f757ca/capsula-darwin-amd64"
      sha256 "359158d3f6e6e67bdf2f8daae361db6a6ed3db473b7513aeb6d0eee05751d631"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a27f85-3f32-760c-8b04-ddb70ad23e4d/capsula-linux-arm64"
      sha256 "b4002db01312d31758e08159ee1e0217da287f55bc3e9833d31006e74294abc7"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a27f85-3a03-7618-9db3-9422e909f0be/capsula-linux-amd64"
      sha256 "ae509f6089bbacb064217eca6ba7123189eba5e07cfa46b704c9561d316ea869"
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
