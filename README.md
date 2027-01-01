# tallica/tap

Personal Homebrew tap.

## Install

```
brew tap tallica/tap
brew trust --tap tallica/tap
brew install tallica/tap/<formula>
```

`brew trust` is required because this is a non-official tap — without it,
Homebrew will refuse to load its formulae.

## Formulae

| Formula | Description |
| --- | --- |
| [`brassyd`](Formula/brassyd.rb) | Self-hosted music server for WiiM and other network players |
| [`incus-beacon`](Formula/incus-beacon.rb) | Watches OCI registries for newer images of Incus OCI containers |
| [`incus-compose`](Formula/incus-compose.rb) | Drop-in replacement for docker compose that runs your compose.yaml on Incus |
| [`incus-compose-beta`](Formula/incus-compose-beta.rb) | Pre-releases of `incus-compose` (conflicts with `incus-compose`) |
| [`incus-templated`](Formula/incus-templated.rb) | Dynamic, zero-touch reverse proxy configuration for Caddy on Incus |
| [`lazyincus`](Formula/lazyincus.rb) | Terminal UI for Incus, in the style of lazydocker |

## Casks

| Cask | Description |
| --- | --- |
| [`brassy`](Casks/brassy.rb) | Desktop app for the Brassy self-hosted music server |
| [`pomodoro`](Casks/pomodoro.rb) | Menu bar timer for the Pomodoro technique |
| [`wklejam`](Casks/wklejam.rb) | Clipboard manager with encrypted history, search, labels and snippets |

## Adding a formula

```
brew create --tap tallica/tap <url>
```

Then edit the generated file in `Formula/` and test with:

```
brew install --build-from-source tallica/tap/<formula>
brew test tallica/tap/<formula>
brew audit --strict tallica/tap/<formula>
```
