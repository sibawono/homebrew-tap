cask "wireddisplay" do
  version "0.5.18"
  sha256 "d9d0126072f13101cbc9f6367bc4640c771f1e285990618fd18cbebe20d78f21"

  url "https://github.com/sibawono/WiredDisplay/releases/download/v#{version}/WiredDisplay-#{version}.dmg"
  name "WiredDisplay"
  desc "Use an iPad as a USB-C or encrypted Wi-Fi Retina display for Mac & headless Mac mini"
  homepage "https://github.com/sibawono/WiredDisplay"

  depends_on macos: ">= :sonoma"

  app "WiredDisplayHost.app"

  zap trash: [
    "~/Library/Logs/WiredDisplayHost.log",
    "~/Library/Preferences/app.wireddisplay.host.plist",
    "~/Library/Preferences/dev.wireddisplay.host.plist",
  ]

  caveats <<~EOS
    Install the matching WiredDisplay iPad app via TestFlight:
      https://testflight.apple.com/join/Jv2ZT4GU
  EOS
end
