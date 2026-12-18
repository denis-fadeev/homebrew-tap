cask "matter" do
  version "0.2.1.1769"
  sha256 "09ca025e05f1a0d85a57255f072bd903daeddf6533ddc4d24a690d460897b78f"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.1.1769/Matter-0.2.1.1769.zip"
  name "Matter"
  desc "Native macOS client for Mattermost"
  homepage "https://github.com/denis-fadeev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  auto_updates true
  app "Matter.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "#{appdir}/Matter.app"]
  end

  caveats "This build is not notarized. Installation removes macOS quarantine from Matter.app."
end
