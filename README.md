# homebrew-supercmd

A [Homebrew](https://brew.sh) tap for [SuperCmd](https://supercmd.sh/) — an open-source, Raycast-compatible launcher for macOS with voice, AI, and memory.

## Installation

Add the tap and install:

```bash
brew tap supercmdlabs/supercmd
brew install --cask supercmd
```


## Requirements

- macOS Sequoia (15) or newer
- Apple Silicon (`arm64`)

SuperCmd 2 does not run on Intel Macs or on macOS 14 and earlier. Homebrew leaves SuperCmd 1.0.26 in place on those Macs.

## Updating

SuperCmd ships with built-in auto-updates (`auto_updates true`), so once installed it will keep itself current. To check for or pull a newer cask version manually:

```bash
brew update
brew upgrade --cask supercmd
```

## Beta

To get new versions early, before they are released to everyone, install the beta cask (`Casks/supercmd@beta.rb`) instead. Beta versions can be less stable.

```bash
brew install --cask supercmd@beta
```

It installs the same `SuperCmd.app`, so it replaces the regular cask: uninstall `supercmd` first (`brew uninstall --cask supercmd`; your settings are kept). A beta install stays on the beta update channel, and you can change the channel in SuperCmd under Settings → About → Update Channel.

## Uninstalling

To remove the app:

```bash
brew uninstall --cask supercmd
```

To also remove application support, caches, preferences, and logs (defined under `zap` in the cask):

```bash
brew uninstall --cask --zap supercmd
```

## What this tap contains

- `Casks/supercmd.rb` — the cask formula that downloads SuperCmd from the official [GitHub releases](https://github.com/SuperCmdLabs/SuperCmd-v2-releases/releases) and installs `SuperCmd.app` into `/Applications`.

## Links

- Website: https://supercmd.sh/
- Releases: https://github.com/SuperCmdLabs/SuperCmd-v2-releases/releases
- Issues with the app itself: https://github.com/SuperCmdLabs/SuperCmd/issues
- Issues with this tap (cask packaging): open an issue in this repository

## License

This tap repository contains only Homebrew packaging metadata. SuperCmd itself is distributed under its own license — see the [upstream project](https://github.com/SuperCmdLabs/SuperCmd) for details.
