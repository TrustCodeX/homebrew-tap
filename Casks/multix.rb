# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "multix" do
  version "0.8.2"
  sha256 "baa75138db32c8c5a40475b7c3d635bd7059c26b0b4f98498bf4d5d73ec832cd"

  url "https://store.trustcode.me/brew/files/01a256e4-2201-7ca4-a5db-c2f5b2c09157/MultiX-v0.8.2-macos-arm64.dmg"
  name "MultiX"
  desc "Mouse, teclado e área de transferência entre computadores"
  homepage "https://store.trustcode.me/apps/multix"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MultiX.app"
end
