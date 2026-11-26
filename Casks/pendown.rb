# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "pendown" do
  version "0.22.0"
  sha256 "b9398983502129e48775f8611ce738006152b039df0b2867a9d28e3262624d58"

  url "https://store.trustcode.me/brew/files/01a1dd79-8fc5-79e0-bae4-d511a01590dc/Pendown-0.22.0-macos-universal.dmg"
  name "Pendown"
  desc "Editor de Markdown"
  homepage "https://store.trustcode.me/apps/pendown"

  depends_on macos: :ventura

  app "Pendown.app"

  caveats <<~EOS
    Pendown is not notarized by Apple: the first time it opens, macOS asks to
    allow it in System Settings, Privacy & Security, Open Anyway.
  EOS
end
