cask "matter" do
  version "0.2.1.1770"
  sha256 "69eaf5306b8012a1c15feb7bd11fa11eca8ffc8ed10c8dcc03f2a60c6dfed4c9"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.1.1770/Matter-0.2.1.1770.zip"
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
