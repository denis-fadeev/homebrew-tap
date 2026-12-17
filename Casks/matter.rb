cask "matter" do
  version "0.2.0.1758"
  sha256 "26eb039385b1f9d70b43bd61fe1aec17c04187bd89516999ad44d373039527ed"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.0.1758/Matter-0.2.0.1758.zip"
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
