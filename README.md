# TinyScribe

**Hold a key, speak, and the text appears where your cursor is.** TinyScribe is an offline voice-dictation app for Mac. Your voice never leaves the computer.

macOS 13 or newer, Apple silicon (M1 and later). Free.

> Status: this repository is not published yet. The commands below work once the first release (v0.1.0) is uploaded.

## Install

With the install script:

```sh
/usr/bin/curl -fsSL https://raw.githubusercontent.com/vishnuchilamakuru/tinyscribe-releases/HEAD/install.sh | sh
```

Or with Homebrew:

```sh
brew install --cask vishnuchilamakuru/tinyscribe/tinyscribe
```

Both put `TinyScribe.app` in `/Applications` (the script uses `~/Applications` if it cannot write there), check the download against its SHA-256 fingerprint, and open the app. Neither uses sudo. You can [read the script](install.sh) first.

Run the same command again to update. Your settings, vocabulary and downloaded models are kept.

## First run

macOS asks for three permissions: **Microphone**, **Accessibility** (to paste for you) and **Input Monitoring** (to see the Fn key). The welcome tour walks you through them. Models are downloaded from inside the app, in Settings > Models.

## Not notarised

TinyScribe is signed with a self-made certificate, not an Apple Developer ID, so it is not notarised. A browser download would be blocked on first open; the install script and the cask clear that flag for you. If you download the zip by hand, run:

```sh
xattr -dr com.apple.quarantine /Applications/TinyScribe.app
```

If the script fails with a certificate or "download failed" error, it uses the macOS `curl` on purpose. Turn off a VPN or web shield for a minute and try again. Never use `curl -k`.

## Options for the script

| Variable | Meaning |
| --- | --- |
| `TINYSCRIBE_VERSION` | Install a specific version, for example `v0.1.0` |
| `TINYSCRIBE_DIR` | Install somewhere else than `/Applications` |
| `TINYSCRIBE_NO_OPEN` | Set to `1` to skip opening the app |

## Uninstall

```sh
brew uninstall --cask tinyscribe      # if you used Homebrew
rm -rf /Applications/TinyScribe.app   # if you used the script
rm -rf ~/Library/Application\ Support/TinyScribe   # also removes downloaded models
```
