cask "wireddisplay" do
  version "0.5.17"
  sha256 "d8f9172795002bd4b16c38568c3566e26ade180a05f9890b15ddf8d951b4cdf2"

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
