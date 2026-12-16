cask "matter" do
  version "0.2.0.1757"
  sha256 "948c74218c1bd7590590f64bd4b6fdf0763b2809a11419e6a86ec96e74f1915a"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.0.1757/Matter-0.2.0.1757.zip"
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
