# homebrew-tap

Homebrew formulae and casks for [dappermint](https://github.com/dappermint)'s tools.

```sh
brew tap dappermint/tap
brew install mac-cleaner

brew trust --cask dappermint/tap/whisky-preview
brew install --cask whisky-preview
```

Casks need `brew trust` first: Homebrew refuses to load one from a third-party
tap until you trust it, because a cask can run code on install.

Or in one step, without tapping first:

```sh
brew install dappermint/tap/mac-cleaner
```

## formulae

| formula | what it is |
| --- | --- |
| [mac-cleaner](https://github.com/dappermint/mac-cleaner) | Whole-surface macOS storage accounting and cleanup TUI |

Formulae here are published automatically by [goreleaser](https://goreleaser.com)
when the upstream project is tagged, so they track releases rather than being
edited by hand.

## casks

| cask | what it is |
| --- | --- |
| [doggirl](https://github.com/dappermint/doggirl) | Performance-focused fork of the Ladybird web browser for Apple Silicon |
| [pixeldish](https://github.com/dappermint/pixeldish) | Dithered procedural wallpapers in the menu bar |
| [sideloadly](https://sideloadly.io) | Sideload iOS apps onto iPhone, iPad and Apple Silicon Macs |
| [snoop](https://github.com/dappermint/snoop) | Mac-first Spotify client and Spotify Connect receiver |
| [whisky-preview](https://github.com/dappermint/Whisky) | Development fork of Whisky, a Wine wrapper for running Windows apps |

Doggirl requires macOS 14.4 or later on Apple Silicon. The pre-alpha app is
ad hoc signed and has not been notarised by Apple.

```sh
brew tap dappermint/tap
brew trust --cask dappermint/tap/doggirl
brew install --cask dappermint/tap/doggirl
```

Sideloadly is an unsigned x86_64 build served from an unversioned url, so the
cask clears the quarantine flag on install, needs Rosetta 2, and skips the
checksum. Upgrades come from the version string on the homepage.

Snoop is ad-hoc signed and not notarized, so the cask clears
the quarantine flag on install.

Whisky Preview is self-signed and not notarized, so the cask clears the
quarantine flag on install. It requires macOS 26 (Tahoe) or later. It uses its own bundle identifier and installs as
`Whisky Preview.app`, so it sits beside a normal Whisky rather than replacing it.
