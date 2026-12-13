# egor-xyz/tap

Homebrew tap for [Devkitty](https://devkitty.app), a Git, GitHub and worktree workspace for macOS with terminals and AI agents.

## Install

```sh
brew install --cask egor-xyz/tap/devkitty
```

Devkitty needs macOS 27 or later.

You can also download the app directly from the [latest release](https://github.com/egor-xyz/devkitty-releases/releases/latest). Both ways install the same signed and notarized app, and your settings stay the same.

## Upgrade

Devkitty updates itself (Sparkle). You can also upgrade with Homebrew:

```sh
brew upgrade --cask devkitty
```

## Uninstall

```sh
brew uninstall --cask devkitty
```

To also remove settings, caches and Board data:

```sh
brew uninstall --cask --zap devkitty
```

## Maintenance

- `Casks/devkitty.rb` points at the release assets in [egor-xyz/devkitty-releases](https://github.com/egor-xyz/devkitty-releases).
- Pull requests run `brew style` and `brew audit --cask --strict --online`.
- A daily job checks the Sparkle feed. When a new build is out, it updates the version and SHA-256, runs the same checks, and opens a pull request.
