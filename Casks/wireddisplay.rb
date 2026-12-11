cask "wireddisplay" do
  version "0.5.16"
  sha256 "fe43a1345b3085047e6bef30e72a6bb2d941d5a29847c159518ccb809e5eecb8"

  url "https://github.com/sibawono/WiredDisplay/releases/download/v#{version}/WiredDisplay-#{version}.dmg"
  name "WiredDisplay"
  desc "Use an iPad as a USB-C or encrypted Wi-Fi Retina display for Mac & headless Mac mini"
  homepage "https://github.com/sibawono/WiredDisplay"

  depends_on macos: ">= :sonoma"

  app "WiredDisplayHost.app"
  app "Extras/SignRelay.app"

  zap trash: [
    "~/Library/Logs/WiredDisplayHost.log",
    "~/Library/Preferences/dev.wireddisplay.host.plist",
  ]

  caveats <<~EOS
    WiredDisplayHost is ad-hoc signed. If macOS blocks it on first launch, run:
      brew install --cask --no-quarantine sibawono/tap/wireddisplay
    or allow it in System Settings > Privacy & Security.

    Install the matching iPad app (WiredDisplay-#{version}.ipa) from:
      https://github.com/sibawono/WiredDisplay/releases/tag/v#{version}
    using the bundled SignRelay.app (installed in /Applications), AltStore, or SideStore.
  EOS
end
