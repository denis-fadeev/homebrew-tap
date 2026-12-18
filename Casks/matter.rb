cask "matter" do
  version "0.2.2.1784"
  sha256 "0b5438a4a5ec2a2fb479755669d3a1f6f41418451809dccd6c133216b63461c1"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.2.1784/Matter-0.2.2.1784.zip"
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
