# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "multix" do
  version "0.7.5"
  sha256 "56f50f9e2b69805a1aa329fc95c5a9c15deb4988cfb4abed4acf64563ebafe98"

  url "https://store.trustcode.me/brew/files/01a255f3-24bd-7a1b-9e81-de251730a8b0/MultiX-v0.7.5-macos-arm64.dmg"
  name "MultiX"
  desc "Mouse, teclado e área de transferência entre computadores"
  homepage "https://store.trustcode.me/apps/multix"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MultiX.app"
end
