cask "matter" do
  version "0.2.3.1785"
  sha256 "cfc2255de84344ee5068b58319678f754e5ba043e4f34bc6fe6ed2f667c0910a"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.3.1785/Matter-0.2.3.1785.zip"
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
