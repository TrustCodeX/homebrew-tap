# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.2.0"
  sha256 "d79c401ffee45865db1cc23a3fe4714cd2f44769bce29fdd48466cad07b7a2a0"

  url "https://store.trustcode.me/brew/files/01a2158c-1be2-710d-9bb4-462ddf63c2ee/e-work-0.2.0-macos-universal.dmg"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  depends_on macos: :monterey

  app "e-work.app"
end
