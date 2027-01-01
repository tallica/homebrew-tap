# Changelog

All notable changes to this tap will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Entries are grouped by date rather than release version, since this tap is not versioned software.

## [2027-01-01]

### Added

- `incus-compose-beta`: added formula at `v1.6.0-beta.2`.

### Changed

- `incus-compose`: bumped to `v1.5.3`.

## [2026-12-31]

### Changed

- `brassy` cask: bumped to `v0.18.0`.
- `brassyd`: bumped to `v0.18.0`.
- `wklejam`: bumped to `v0.6.0`.

## [2026-12-29]

### Added

- `brassy` cask: added at `v0.17.1`.
- `brassyd`: added formula at `v0.17.1`.
- `wklejam` cask: added at `v0.4.0`.

### Changed

- `incus-compose`: bumped to `v1.5.2`.
- `incus-templated`: bumped to `v1.0.0`.
- `pomodoro`: bumped to `v0.3.4`.
- `wklejam`: bumped to `v0.5.1`.

## [2026-12-23]

### Changed

- `incus-compose`: bumped to `v1.5.1`.

## [2026-11-29]

### Added

- `incus-templated`: added formula at `v1.0.0-beta.2`.

## [2026-11-23]

### Changed

- `incus-compose`: bumped to `v1.4.2`.

## [2026-11-15]

### Changed

- `incus-compose`: bumped to `v1.4.1`.

## [2026-11-14]

### Added

- `incus-beacon`: added formula at `v0.5.1`.

### Changed

- `lazyincus`: bumped to `v0.17.0`, then `v0.17.1`.

## [2026-11-11]

### Changed

- `incus-compose`: bumped to `v1.4.0`.

## [2026-10-19]

### Changed

- `incus-compose`: bumped to `v1.3.5`.

## [2026-10-18]

### Changed

- `lazyincus`: bumped to `v0.16.1`.

## [2026-10-17]

### Changed

- `lazyincus`: bumped to `v0.16.0`.
- `pomodoro` cask: bumped to `v0.3.3`.

## [2026-10-10]

### Changed

- `lazyincus`: bumped to `v0.15.0`.

## [2026-10-08]

### Changed

- `lazyincus`: bumped to `v0.14.0`.

## [2026-10-03]

### Changed

- `lazyincus`: bumped to `v0.13.0`, then to `v0.13.1`.

## [2026-10-02]

### Changed

- `lazyincus`: bumped to `v0.12.0`.

## [2026-09-29]

### Changed

- `lazyincus`: bumped to `v0.11.0`.

## [2026-09-28]

### Fixed

- `incus-compose`: set proper linux binaries

## [2026-09-27]

### Changed

- `lazyincus`: bumped to `v0.10.0`.
- `lazyincus`: bumped to `v0.10.1`.

## [2026-09-26]

### Changed

- `lazyincus`: bumped to `v0.9.1`.
- `pomodoro` cask: bumped to `v0.2.0`.
- `pomodoro` cask: bumped to `v0.3.0`.
- `pomodoro` cask: bumped to `v0.3.1`.

## [2026-09-25]

### Changed

- `lazyincus`: bumped to `v0.9.0`.

## [2026-09-22]

### Added

- `pomodoro` cask: new Pomodoro timer app, installed from prebuilt macOS release binary
  (`v0.1.0`). `--only-tap-syntax` in CI already covers Casks (`brew style`/`readall`/`audit`
  run tap-wide), so no CI changes were needed.

## [2026-09-20]

### Changed

- `lazyincus`: bumped to `v0.8.1` and switched from a source build to prebuilt release binaries
  (macOS arm64/amd64, Linux arm64/amd64), now that release tarballs are published. `--HEAD`
  installs still build from source via `make build`.

## [2026-09-19]

### Added

- Basic tap structure: `README.md`, `LICENSE` (MIT), and CI workflow using `brew test-bot`.
- `incus-compose` formula.
- `lazyincus` formula (builds from source; no release binaries yet).

### Fixed

- `incus-compose`: fix `brew test-bot --only-tap-syntax` failures — `readall --os=all --arch=all`
  errored because no URL was defined for Linux, and `audit` flagged the explicit `version` as
  redundant with the version scanned from the URL. Added `depends_on :macos` with Linux-side URL
  stanzas (unused at install time, only present so readall can parse the formula) and dropped the
  explicit `version`.
- `lazyincus`: `--HEAD` builds reported a stale version (e.g. `v0.6.1-22-gfd5f7d8` for a commit
  actually tagged `v0.7.0`) because Homebrew's HEAD git checkout fetches with `tagOpt=--no-tags`,
  so the Makefile's `git describe --tags` couldn't see release tags. `install` now runs
  `git fetch --tags origin` before building on HEAD.
