# Local patches

Put one standard unified diff patch per file here, using names such as `001-fix-playback.patch` and `002-update-branding.patch`. The workflow applies `.patch` files in alphabetical order to a fresh checkout of `homelessbrian/NuvioPlusIPTV` (the `dev` branch by default). A patch that no longer applies stops the build instead of silently producing an unpatched APK.

To make a patch, start with a clean checkout of the upstream revision you intend to target, make the changes, then save the diff with binary files included:

```sh
git diff --binary > patches/001-my-change.patch
```

The workflow can also be started manually with another upstream branch, tag, or commit. It builds the `fullRelease` APK using CI/debug signing and uploads the APKs as a workflow artifact; it does not publish a release. No patch files are present yet, so the first build runs upstream unchanged.
