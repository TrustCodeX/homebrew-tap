# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "pendown" do
  version "0.22.2"
  sha256 "0cc3ca4f2f1f8337f6c418ce01b756368e1c3e5489d2fd1245e8138f9166f9ab"

  url "https://store.trustcode.me/brew/files/01a25318-d5be-7123-82a4-2c6340f891b0/Pendown-0.22.2-macos-universal.dmg"
  name "Pendown"
  desc "Editor de Markdown"
  homepage "https://store.trustcode.me/apps/pendown"

  depends_on macos: :ventura

  app "Pendown.app"
end
