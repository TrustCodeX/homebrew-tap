# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.3.20"
  sha256 "73e8939d947b14848cf8a6ab74e736f8f39e1f4265f30487dc206e8da9ea3876"

  url "https://store.trustcode.me/brew/files/01a23411-5377-7eae-ae41-530fb54b533f/e-work-0.3.20-macos-aarch64.app.zip"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "e-work.app"
end
