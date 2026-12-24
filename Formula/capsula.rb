# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.21.1"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a57f-0f97-79bf-aa37-ad0dac2af84e/capsula-darwin-arm64"
      sha256 "2c7d4364f7fe2c2b2359a9f4cae063fa22db480edf3020aa240241a139d8fbcc"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a57f-07e5-7918-a8db-2bc786054bb2/capsula-darwin-amd64"
      sha256 "b54cabee1d51942b87467f4b461a7ee937b83348b2ef55a479fdedd04810bd17"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a2a57f-17f4-7a5a-8a6b-30187310c887/capsula-linux-arm64"
      sha256 "7e4edb0ac5ff6ef213de7d434c9caef1c60909f2fe9a6264bf61c7e9e1e21f7e"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a2a57f-12fd-7a53-b16d-50f2cb1976ee/capsula-linux-amd64"
      sha256 "9352ed0b64d4e4c17f607de44616b94f423ddd820c6fe3a1f1e62f56477421d4"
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
