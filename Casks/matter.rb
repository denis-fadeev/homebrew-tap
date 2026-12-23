cask "matter" do
  version "0.2.4.1838"
  sha256 "24fc625badb6ea47134dd6006035515b6e9009da9885ab7851e4a05f0ec72a51"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/v0.2.4.1838/Matter-0.2.4.1838.zip"
  name "Matter"
  desc "Native macOS client for Mattermost"
  homepage "https://github.com/denis-fadeev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  auto_updates true
  app "Matter.app"
end
