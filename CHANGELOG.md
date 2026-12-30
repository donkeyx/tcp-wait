# Changelog

All notable changes to this project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

Changes on `master` since [v2.1.2](https://github.com/donkeyx/tcp-wait/releases/tag/v2.1.2).
The next `v*` tag will publish these notes through GoReleaser.

### Security

- Publish a distroless static image (`gcr.io/distroless/static-debian13:nonroot`) pinned by digest, running as UID 65532.
- Pin GitHub Actions to commit SHAs and attach max provenance plus an SBOM to published images.
- Replace Dependabot with Renovate for Go toolchain, Docker digests, and Actions updates.
- Add [SECURITY.md](SECURITY.md) for private vulnerability reports.

### Changed

- Bump the Go toolchain to 1.27.5.

### Compatibility

- The published image no longer includes a shell. Use an ephemeral debug container if you need to inspect a running wait or init container.
- `tcp-wait -- cmd` still works when the binary is copied into an app image that contains the target command.

## [v2.1.2] - 2026-12-07

- Build with Go 1.27.4.

[Unreleased]: https://github.com/donkeyx/tcp-wait/compare/v2.1.2...HEAD
[v2.1.2]: https://github.com/donkeyx/tcp-wait/compare/v2.1.1...v2.1.2
