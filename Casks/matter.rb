cask "matter" do
  version "0.2.4.1829"
  sha256 "abb646038d1a21903460ab203e9d55d1555f396bd57f7f950d356ff3378336c8"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.4.1829/Matter-0.2.4.1829.zip"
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
