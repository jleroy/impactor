# decompress

Fork of the [`decompress`](https://github.com/rusty-ferris-club/decompress)
crate by Dotan Nahum, licensed under the Apache License 2.0 (see `LICENSE`).

Based on upstream commit `80a9771` (2023-02-27), published as decompress 0.6.0.

Changes from upstream:

- Add LZMA support (`.lzma`, `.tlz`, `.tar.lzma`) using `lzma-rs`, needed to
  extract tweak `.deb` packages that use `data.tar.lzma`
- Remove RAR support (`unrar`)
- Remove the per-format Cargo features: all decompressors are always built
- Update dependencies (`zip`, `zstd`, `bzip2`, `derive_builder`, `infer`,
  `thiserror`) and switch from `xz` to `liblzma`
- Anchor the `xz` file name pattern (`\.xz$`)
- Remove Windows-specific code
- Remove the crate documentation, tests and examples
