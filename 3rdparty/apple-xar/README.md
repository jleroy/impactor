# apple-xar

Copy of the [`apple-xar`](
https://github.com/indygreg/apple-platform-rs/tree/main/apple-xar) crate by
Gregory Szorc, licensed under the Mozilla Public License 2.0 (see `LICENSE`).

Based on upstream commit `0ebbd2e` (2026-08-08), packaged with `cargo package`.
It is still versioned 0.20.0 like the latest crates.io release, but includes
unreleased changes required by `apple-codesign` from the same revision (see
`3rdparty/apple-codesign`): `x509-certificate` 0.25,
`cryptographic-message-syntax` 0.28 and `liblzma` instead of `xz2`.

No changes from upstream.
