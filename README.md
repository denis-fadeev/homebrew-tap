# Matter for macOS

[Download Matter](https://matter.fadeev.fun/Matter.dmg) for Apple silicon Macs running macOS 15 or later. Open the disk image and drag Matter to Applications.

Matter checks for signed updates while running and installs them when you quit with Command-Q. Closing the window keeps Matter running. If you installed build 1757 or later through Homebrew, keep the app installed. No migration is required.

For builds older than 1757, save pending work, sign out, quit Matter and install the current version from the disk image. Early unencrypted sessions are not imported.

This repository hosts the [Sparkle feed](appcast.xml) and release downloads for existing installations.

## Sign in

Open Matter and sign in using your Mattermost server URL, username or email, and password. Matter stores the session token and encryption key in Keychain. It encrypts local messages, drafts, preferences and cached images. Cached videos and files you save to Downloads remain unencrypted.
