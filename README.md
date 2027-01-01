<p align="center"><img src="images/icon.png" width="112" alt="TinyScribe icon"></p>

<h1 align="center">TinyScribe</h1>

<p align="center"><b>Hold a key, speak, and the text appears where your cursor is.</b><br>
An offline voice-dictation app for Mac. Your voice never leaves the computer.</p>

<p align="center">
<a href="https://github.com/tinyscribeapp/tinyscribe-releases/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/tinyscribeapp/tinyscribe-releases?color=4d63ff&label=release"></a>
<img alt="macOS 13 or newer" src="https://img.shields.io/badge/macOS-13%2B-9b6bff">
<img alt="Apple silicon" src="https://img.shields.io/badge/Apple%20silicon-M1%20and%20later-4d63ff">
<img alt="Free" src="https://img.shields.io/badge/price-free-ffe14a">
</p>

<p align="center">
<a href="https://tinyscribeapp.github.io">Website</a> ·
<a href="https://github.com/tinyscribeapp/tinyscribe-releases/releases/latest">Download</a> ·
<a href="https://buymeacoffee.com/vishnuchi">Buy me a coffee</a>
</p>

<p align="center"><img src="images/welcome-0.png" width="560" alt="TinyScribe welcome window"></p>

## What it does

- **Works offline.** Speech recognition runs on your Mac. Audio and dictated text are never uploaded.
- **English, Hindi and Telugu,** with automatic language detection. Download only the languages you need.
- **Pastes at your cursor** in any app, or types as you speak (beta).
- **Never types into password fields.** The text waits on the clipboard instead.
- **Nine shortcut keys:** Fn, or Option, Command, Control and Shift on either side. Hold to talk, or press once to start and once to stop.
- **Fits the app you are in:** chat apps lose the final full stop, terminals get one clean line.
- **Your own vocabulary** for names and words it gets wrong, and themes for the popup.

## Install

Open Terminal, paste this line and press Return:

```sh
/usr/bin/curl -fsSL https://raw.githubusercontent.com/tinyscribeapp/tinyscribe-releases/HEAD/install.sh | sh
```

Or download the zip from the [latest release](https://github.com/tinyscribeapp/tinyscribe-releases/releases/latest).

The script puts `TinyScribe.app` in `/Applications` (it uses `~/Applications` if it cannot write there), checks the download against its SHA-256 fingerprint, and opens the app. It does not use sudo. You can [read the script](install.sh) first. Run the same command again to update. Your settings, vocabulary and downloaded models are kept.

Needs macOS 13 or newer on an Apple silicon Mac (M1 and later).

## A look around

<table>
<tr>
<td align="center" width="50%"><img src="images/settings.png" alt="Settings" height="420"><br><sub><b>Settings</b><br>Shortcut, language and popup position</sub></td>
<td align="center" width="50%"><img src="images/models.png" alt="Models" height="420"><br><sub><b>Models</b><br>Download only what you need, each one checked</sub></td>
</tr>
<tr>
<td align="center"><img src="images/per-app.png" alt="Per-app behaviour" height="420"><br><sub><b>Per-app behaviour</b><br>Choose how text is shaped for each app</sub></td>
<td align="center"><img src="images/vocabulary.png" alt="Vocabulary" height="420"><br><sub><b>Vocabulary</b><br>Teach it your names and terms</sub></td>
</tr>
</table>

<p align="center"><img src="images/appearance.png" height="420" alt="Appearance"><br><sub><b>Appearance</b> · pick a colour theme for the popup</sub></p>

## First run

macOS asks for three permissions: **Microphone**, **Accessibility** (to paste for you) and **Input Monitoring** (to see the Fn key). The welcome tour walks you through them. Models are downloaded from inside the app, in Settings > Models.

## Not notarised

TinyScribe is signed with a self-made certificate, not an Apple Developer ID, so it is not notarised. A browser download would be blocked on first open; the install script clears that flag for you. If you download the zip by hand, run:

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
rm -rf /Applications/TinyScribe.app
rm -rf ~/Library/Application\ Support/TinyScribe   # also removes downloaded models
```

## Third-party licences

TinyScribe uses [TinyASR](https://github.com/dkaraush/tinyasr) (Apache 2.0) and [Silero VAD](https://github.com/snakers4/silero-vad) (MIT). The notice and full licence texts are in [licenses](licenses).
