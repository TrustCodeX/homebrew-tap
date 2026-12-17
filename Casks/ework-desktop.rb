# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "ework-desktop" do
  version "0.3.23"
  sha256 "faadc9cdaa96b2b0c782651bf2a5a28abac31304a2ebf2b1af49aee59e29f36a"

  url "https://store.trustcode.me/brew/files/01a28580-1dad-7607-a98b-1a6f0e383073/e-work-0.3.23-macos-aarch64.app.zip"
  name "e-work Desktop"
  desc "Suas tarefas e contas e-work em um só aplicativo"
  homepage "https://store.trustcode.me/apps/ework-desktop"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "e-work.app"
end
