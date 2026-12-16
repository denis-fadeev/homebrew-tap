# Matter for macOS

A native Mattermost client for Apple silicon Macs running macOS 15 or later.

## Before installing

This build has an Apple Development signature and is **not notarized**. The cask verifies the download against its SHA-256 checksum and removes the macOS quarantine attribute from Matter.app, bypassing the usual Gatekeeper download check. Install only if you trust the publisher. You can [inspect the cask](Casks/matter.rb) first.

The app installs as `/Applications/Matter.app`. If another Matter.app is already installed there, do not overwrite it.

## Install

```sh
brew install --cask denis-fadeev/tap/matter
```

Open Matter and sign in using your Mattermost server URL, username or email, and password. Matter stores the session token and encryption key in Keychain. It encrypts local messages, drafts, preferences and cached images. Cached videos and files you save to Downloads remain unencrypted.

This release does not import unencrypted sessions from early builds. If you signed in on build 1751, save any pending work and sign out before upgrading.

## Update

Starting with build 1757, Matter checks for updates roughly once an hour while running. It downloads signed updates in the background and installs them when you quit Matter (Command-Q). Closing the window keeps Matter running. The next launch uses the installed update.

If you installed an earlier build via Homebrew, quit Matter and run this once to get automatic updates

```sh
brew update
brew upgrade --cask --greedy denis-fadeev/tap/matter
```

## Uninstall

```sh
brew uninstall --cask denis-fadeev/tap/matter
```

Uninstalling leaves local data in place. Sign out first to end your session.
