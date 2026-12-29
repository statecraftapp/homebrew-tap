# Homebrew Tap for Statecraft

Official [Homebrew](https://brew.sh) tap for [Statecraft](https://statecraftapp.com).

## Install

### macOS Desktop App (includes the `statecraft` CLI and bundled Node.js)

```sh
brew install --cask statecraftapp/tap/statecraft
```

> Desktop users should install **only** the cask — it already bundles the `statecraft` CLI and puts it on your `PATH`.

### Command-Line Interface Only (macOS & Linux)

```sh
brew install statecraftapp/tap/statecraft
```

`statecraft local start` requires Node.js 22.13+ (22.13+, 24, or 26) on your `PATH`. On Linux, prebuilt binaries require glibc 2.35+ (Ubuntu 22.04+, Debian Bookworm+).

## Upgrade

```sh
# Desktop app
brew upgrade --cask statecraft

# CLI formula
brew upgrade statecraft
```

## Notes on Uninstalling

`brew uninstall --cask --zap statecraft` removes disposable macOS caches, logs, and preferences, and intentionally preserves your local SQLite database (`~/.statecraft/local/`) and synced project folders (`~/Statecraft/`). Remove those directories manually if you want a complete wipe.
