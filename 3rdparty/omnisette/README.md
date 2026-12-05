# omnisette

Fork of `omnisette` from SideStore's [apple-private-apis](
https://github.com/SideStore/apple-private-apis/tree/main/omnisette). It
generates the "anisette" data required to authenticate with Apple's servers.

Based on upstream commit `ec6e69a` (2024-05-05), the latest change to
omnisette upstream.

Changes from upstream:

- Remote anisette v3:
  - Use `https://mac-ani.jkcoxson.com` as the default server instead of
    `https://ani.sidestore.io`
  - When the server reports a Mac identity that Apple refuses (Mac OS X
    older than 11, or an OS written "macOS"), present a current Mac
    (`CURRENT_MAC_CLIENT_INFO`, `CURRENT_MAC_USER_AGENT`) instead
  - Return the `User-Agent` header along with the anisette headers
- Send `X-Mme-Client-Info` only on the GSA `lookup` request, with an `akd`
  identity (`LOOKUP_CLIENT_INFO`), instead of an Xcode identity on every
  request
- Remove the AOSKit provider (`aos_kit.rs`) and the legacy remote anisette
  provider (`remote_anisette.rs`), with their Cargo features and settings
- Remove the synchronous API: the async API is always used
- Remove Windows and Linux support: only macOS on Apple Silicon is supported,
  and the local provider always loads the `arm64-v8a` Android libraries
- Update dependencies (`tokio-tungstenite` 0.27, `rand` 0.9, workspace
  versions) and remove unused ones (`dlopen2`, `objc`, `objc-foundation`)
