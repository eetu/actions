# Changelog

Notable changes to eetu/actions. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the actions use
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.4.0] - 2026-12-21

### Changed

- **renovate:** updates come in the Dependabot groups, on Mondays: an ecosystem's patches and
  its minors from 1.0 on together, a major or a minor below 1.0 alone, families and formatters in
  their own pull requests, and every GitHub Actions update in one, majors included. New pull requests have no hourly limit, so a
  repository that runs Renovate once on a Monday gets all of them, not 2.

## [1.3.0] - 2026-12-19

### Added

- **dependabot:** with a GitHub App's `app-client-id` and `app-private-key`, a GitHub Actions bump
  merges itself too.

## [1.2.0] - 2026-12-19

### Fixed

- **renovate:** an image from GHCR, Quay or ECR, which publish no release times, gets its
  updates without a release age instead of never.

## [1.1.0] - 2026-12-19

### Added

- **dependabot:** holds `.github/dependabot.yml` to the house cooldowns and groups on every
  pull request, and turns on auto-merge for a Dependabot pull request that doesn't bump
  GitHub Actions.
- **renovate:** `renovate/default.json`, a preset with the same cooldowns as release ages and
  minor and patch updates grouped.

## [1.0.0] - 2026-12-19

### Added

- **release-notes:** a tag's GitHub release notes from CHANGELOG.md, its version's section and
  compare link (a prerelease without a section of its own gets its base version's), and with
  `create: true` the release itself.

[Unreleased]: https://github.com/eetu/actions/compare/v1.4.0...HEAD
[1.4.0]: https://github.com/eetu/actions/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/eetu/actions/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/eetu/actions/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/eetu/actions/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/eetu/actions/releases/tag/v1.0.0
