# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.2.2"
  sha256 "67bc588cfae1002518d3a835c5643178a2782de1ba72d22ab71345a82fdf8885"

  url "https://store.trustcode.me/brew/files/01a2183a-c700-7e69-aded-898d324a7382/e-work-0.2.2-macos-universal.dmg"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  depends_on macos: :monterey

  app "e-work.app"
end
