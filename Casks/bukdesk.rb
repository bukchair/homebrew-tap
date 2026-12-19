cask "bukdesk" do
  version "1.0.0"
  sha256 "24a0ec231bde8f24b87b87b62ae9d1c5dc0c98e7fb6947bf7a250963eed2a180"

  url "https://storage.googleapis.com/bukdesk-updates/bukdesk/stable/macos-universal/BukDesk_#{version}_universal.dmg"
  name "BukDesk"
  desc "Share one mouse, keyboard and clipboard across computers"
  homepage "https://bukdesk.com/"

  # The app's own update manifest: a signed JSON whose payload is base64 JSON with the version.
  livecheck do
    url "https://storage.googleapis.com/bukdesk-updates/bukdesk/stable/darwin-aarch64/latest.json"
    strategy :json do |json|
      payload = json["payload"]
      next if payload.blank?

      JSON.parse(payload.tr("-_", "+/").unpack1("m"))["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "BukDesk.app"

  uninstall launchctl: "co.il.bscale.bukdesk.start",
            quit:      "co.il.bscale.bukdesk"

  zap trash: [
    "~/BukDesk",
    "~/Library/Application Support/co.il.bscale.bukdesk",
    "~/Library/Caches/co.il.bscale.bukdesk",
    "~/Library/LaunchAgents/co.il.bscale.bukdesk.start.plist",
    "~/Library/Preferences/co.il.bscale.bukdesk.plist",
    "~/Library/Saved Application State/co.il.bscale.bukdesk.savedState",
    "~/Library/WebKit/co.il.bscale.bukdesk",
  ]
end
