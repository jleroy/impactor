# apple-codesign

Patched copy of the [`apple-codesign`](
https://github.com/indygreg/apple-platform-rs/tree/main/apple-codesign) crate
by Gregory Szorc, licensed under the Mozilla Public License 2.0 (see `LICENSE`).

Based on the apple-codesign 0.29.0 release published on crates.io, built
from upstream commit `2312b1e` (2024-11-29). 

Changes from upstream:

- Set the permissions of Mach-O files to `0o755` before signing them (bundle
  Mach-O files, the main executable and standalone binaries)
- Allow signing bundles whose `Info.plist` has no bundle identifier
- Export all of `macho_universal` (not only `UniversalBinaryBuilder`)
- Add `MachFile::iter_macho_mut()` and `MachFile::nth_macho_mut()`
