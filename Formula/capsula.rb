# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
class Capsula < Formula
  desc "Publica e inspeciona os apps da loja pela linha de comando"
  homepage "https://store.trustcode.me/apps/capsula"
  version "0.20.15"

  on_macos do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a271ba-8933-76f9-8e1f-3ef8e79c99bd/capsula-darwin-arm64"
      sha256 "84643adf9f0dd96aa4973f2b0d6ab72496017a2a9c0ea356928977b49f65f231"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a271ba-8524-7f2f-b86e-479eaa1111af/capsula-darwin-amd64"
      sha256 "df4812c996220a8e88f28e16fd7e7aff8ce4a3ccf7aed2e24ea8a272771bb3a3"
    end
  end

  on_linux do
    on_arm do
      url "https://store.trustcode.me/brew/files/01a271ba-930a-7b7c-ac81-82e826e91900/capsula-linux-arm64"
      sha256 "7fd1ccb46ac871da882b19b84df3526ef07354cc9f6689477ba1518299c10c90"
    end
    on_intel do
      url "https://store.trustcode.me/brew/files/01a271ba-8d6b-7557-bf13-01e19fe9893c/capsula-linux-amd64"
      sha256 "8f743275653fb2d47df02da0b3e51f18737a486db07c79c4569ae808aec933bf"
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
