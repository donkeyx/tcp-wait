# Changelog

All notable changes to this project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/).

## [v2.2.0] - 2026-12-31

Changes on `master` since [v2.1.2](https://github.com/donkeyx/tcp-wait/releases/tag/v2.1.2).
The next `v*` tag will publish these notes through GoReleaser.

### Image changes (action may be needed)

- The published image moved from Alpine (root, busybox shell) to distroless static (`gcr.io/distroless/static-debian13:nonroot`).
- The image now runs as UID 65532 and has no shell.
- `-- cmd` only works when `tcp-wait` is copied into an image that contains the target binary.
- Shell-based debugging of a running wait or init container needs an ephemeral debug container.

### Security

- Pin the distroless base image by digest.
- Pin GitHub Actions to commit SHAs and attach max provenance plus an SBOM to published images.
- Replace Dependabot with Renovate for Go toolchain, Docker digests, and Actions updates.
- Add [SECURITY.md](SECURITY.md) for private vulnerability reports.

### Changed

- Bump the Go toolchain to 1.27.5.

## [v2.1.2] - 2026-12-07

- Build with Go 1.27.4.

[Unreleased]: https://github.com/donkeyx/tcp-wait/compare/v2.1.2...HEAD
[v2.1.2]: https://github.com/donkeyx/tcp-wait/compare/v2.1.1...v2.1.2
