# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.3.21"
  sha256 "a1b5329ec7bd70c47733e8b9b7138e348b69f4a7a40ebe133e2f42a384834332"

  url "https://store.trustcode.me/brew/files/01a284fa-d8f5-7448-a420-0129ebba93cb/e-work-0.3.21-macos-aarch64.app.zip"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "e-work.app"
end
