# Local patches

Put one standard unified diff patch per file here, using names such as `001-fix-playback.patch` and `002-update-branding.patch`. The workflow applies `.patch` files in alphabetical order to a fresh checkout of `homelessbrian/NuvioPlusIPTV` (the `dev` branch by default). A patch that no longer applies stops the build instead of silently producing an unpatched APK.

To make a patch, start with a clean checkout of the upstream revision you intend to target, make the changes, then save the diff with binary files included:

```sh
git diff --binary > patches/001-my-change.patch
```

The workflow can also be started manually with another upstream branch, tag, or commit. It builds the `fullRelease` APK using CI/debug signing and uploads the APKs as a workflow artifact; it does not publish a release.

The first patch, `001-nutube-video-formats.patch`, adds a read-only Video formats panel to NuTube's player settings. It reports the formats exposed by Media3 for the current stream, including resolution, codec, bitrate, frame rate, device support, and which format is selected. It cannot list formats that the stream does not expose to the player.

## Workflows

- **Build patched Nuvio + IPTV** (`.github/workflows/build-patched-nuvio.yml`) runs on patch pushes, pull requests, a daily schedule, and manually. It applies the patches, builds the `fullRelease` APK with CI/debug signing, and uploads the APKs as a workflow artifact. It does not publish a release.
- **Release Patched Nuvio + IPTV** (`.github/workflows/release-patched-nuvio.yml`) is the full, manually started release workflow modeled on NuvioPlusIPTV's release workflow. It checks out a chosen upstream branch, tag, or commit, applies the patches, writes the app keys, signs with the release keystore, builds the `fullRelease` APKs, packages the OpenVPN 2 corresponding source, publishes a GitHub release on this repository, and updates the `downloader` release link.

The release workflow uses the same secrets as NuvioPlusIPTV's release workflow. `LIVETV_APP_KEY` is required. `LIVETV_KEYSTORE_BASE64` is optional; if it is not set, the upstream repository's keystore is used so the APKs can update over an installed NuvioPlusIPTV app. Add the optional app keys (`NUVIO_BACKEND_URL`, `NUVIO_BACKEND_KEY`, `TMDB_API_KEY`, Trakt, Simkl, MDBList, Google Drive, Premiumize, IMDb ratings, IntroDB, TheSportsDB) to this repository's Actions secrets to enable those features.
