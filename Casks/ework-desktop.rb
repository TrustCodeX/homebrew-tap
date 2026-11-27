# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.3.3"
  sha256 "f06da4cbed905b7d17202c49299cb8ab8c8a7f63176b57d272711d8e5dd420a6"

  url "https://store.trustcode.me/brew/files/01a21aab-43f5-727c-a789-707f270c02e5/e-work-0.3.3-macos-universal.dmg"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  auto_updates true
  depends_on macos: :monterey

  app "e-work.app"
end
