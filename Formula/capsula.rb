# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.26"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a279c5-7be3-71c8-88be-297de11a1837/capsula-darwin-arm64"
      sha256 "f4f76c911322c7b5d057adac0188e88833c8af03c7072d1ee186de5b61e22019"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a279c5-7834-732c-9f6a-05f410ba0096/capsula-darwin-amd64"
      sha256 "1d7b13c47581a25b95ffe4ba2f0685df20123bb86757761bf4f10cd01910965c"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a279c5-8a80-753f-afbd-a575a8f32c14/capsula-linux-arm64"
      sha256 "c1605d06bbc6b45899434fa558229f4d734b28d819fe02e15ba574ccdbafc0bb"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a279c5-831d-7d5f-b133-564ba60695fd/capsula-linux-amd64"
      sha256 "7b9f33390b87ad76f855967bd7d258cdba0ebe8ed4c7e933cc61e43b357c109d"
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
