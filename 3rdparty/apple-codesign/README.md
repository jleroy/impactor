# apple-codesign

Patched copy of the [`apple-codesign`](
https://github.com/indygreg/apple-platform-rs/tree/main/apple-codesign) crate
by Gregory Szorc, licensed under the Mozilla Public License 2.0 (see `LICENSE`).

Based on upstream commit `0ebbd2e` (2026-08-08), packaged with `cargo package`.
It is still versioned 0.29.0 like the latest crates.io release, but includes
unreleased changes and requires `apple-xar` from the same upstream revision (see
`3rdparty/apple-xar`).

Changes from upstream:

- Set the permissions of Mach-O files to `0o755` before signing them (bundle
  Mach-O files, the main executable and standalone binaries)
- Allow signing bundles whose `Info.plist` has no bundle identifier
- Export all of `macho_universal` (not only `UniversalBinaryBuilder`)
- Add `MachFile::iter_macho_mut()` and `MachFile::nth_macho_mut()`
- Replace the deprecated `core::u32::MAX` with `u32::MAX`
- Remove support for platforms other than macOS: Windows certificate store
  integration, platform conditions and Linux/Windows test special cases
