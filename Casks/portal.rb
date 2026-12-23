cask "portal" do
  version "0.1.136"
  sha256 "6d2fbb9637591927e5d6c9183c607adaf73c68ea3fd31a4e38799e6351b6e122"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/portal-v#{version}/Portal-#{version}.zip"
  name "Portal"
  desc "Transfer files between iPhone and Mac over the local network"
  homepage "https://portal.fadeev.fun/mac"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Portal.app"

  postflight_steps do
    run "/usr/bin/codesign", args: ["--verify", "--strict", "--deep", "{{appdir}}/Portal.app"]
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Portal.app"], writable_paths: ["Portal.app"], writable_base: :appdir
  end
end
