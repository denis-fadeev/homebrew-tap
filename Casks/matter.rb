cask "matter" do
  version "0.2.1.1771"
  sha256 "3bcdf5cdb6b900ccb27111f1c22ca06c7caa1a1eee3150395516392da73dbb94"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.1.1771/Matter-0.2.1.1771.zip"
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
