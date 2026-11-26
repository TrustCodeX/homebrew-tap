# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "multix" do
  version "0.7.0"
  sha256 "fb2f14001384a99103027d9328a5bde7479f5ba2bb57a60c68e7f3247fe0b151"

  url "https://store.trustcode.me/brew/files/01a1dd7a-0dbd-7dde-9faa-d9c8d3b9d223/MultiX-v0.7.0-macos-arm64.dmg"
  name "MultiX"
  desc "Mouse, teclado e área de transferência entre computadores"
  homepage "https://store.trustcode.me/apps/multix"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MultiX.app"
end
