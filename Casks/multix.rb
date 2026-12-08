# Written by bin/sync.py from https://store.trustcode.me/brew/tap.json: do not edit by hand.
cask "multix" do
  version "0.7.4"
  sha256 "a25726478a652210cd29ebf29a9026a463c5cef42621af47fce95c68c17f7595"

  url "https://store.trustcode.me/brew/files/01a25309-d521-7cfb-8f85-429415c2b761/MultiX-v0.7.4-macos-arm64.dmg"
  name "MultiX"
  desc "Mouse, teclado e área de transferência entre computadores"
  homepage "https://store.trustcode.me/apps/multix"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MultiX.app"
end
