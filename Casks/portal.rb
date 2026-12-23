cask "portal" do
  version "1.0.293"
  sha256 "101ecb99af3b223be75f5e5adb8c7dce5192e762bb67c128b6659322918d775c"

  url "https://github.com/denis-fadeev/homebrew-tap/releases/download/portal-v#{version}/Portal-#{version}.zip"
  name "Portal"
  desc "Transfer files between iPhone and Mac over the local network"
  homepage "https://portal.fadeev.fun/mac"

  depends_on macos: :ventura

  app "Portal.app"

  postflight_steps do
    run "/usr/bin/codesign", args: ["--verify", "--strict", "--deep", "{{appdir}}/Portal.app"]
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Portal.app"], writable_paths: ["Portal.app"], writable_base: :appdir
  end
end
