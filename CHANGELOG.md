# Changelog

All notable changes to official Acorn packages and showcase examples in `bitmunk-ai/acorns` are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and each package follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html) independently with `<pkg>-v<X.Y.Z>` Git tags.

## [bm_web_kit-v0.5.1] - 2026-12-27

### Changed

- Decoupled `bm_web_kit` from Bitmunk compiler version numbers: changed `X-Powered-By` response header from `Bitmunk/0.5.0` to `Bitmunk` in `packages/bm_web_kit/src/http.bm` and updated its inline test assertion.
- Bumped `packages/bm_web_kit/acorn.bm` and `kit_version()` in `packages/bm_web_kit/src/lib.bm` to `0.5.1` (`8452fcb2b5db9d93f35456caaed816de18de3f21f35e76ae3ba80bc616df1730`).
- Re-locked all 6 showcase examples under `examples/` to the new `bm_web_kit` `0.5.1` SHA-256 Merkle hash.

## [v0.5.0] - 2026-12-27

### Added

- Extracted the 5 official Acorn packages from `bitmunk-ai/bitmunk` v0.5.0 with byte-identical SHA-256 Merkle hashes:
  - `bm_base64` `0.1.1` (`6ef2722c8a972f151ecaa4747a5777707d46c7b69ce54cd274c641a3c1c37dd8`)
  - `bm_json` `0.1.1` (`3c100a24476eec531c0a3883d6a0d5d97c6921baa9aea8ae55ff727811f67d58`)
  - `bm_nb3` `0.1.1` (`5fff8206af50e6c213b66c72877bf2a03db0f76048462a738b68e24e3dfbc111`)
  - `bm_odm` `0.2.0` (`c829d413c3f38bc0ab632726a4ca72aed03aaa8d9365c927efb05bfc69b495d4`)
  - `bm_web_kit` `0.5.0` (`20ad327e4360057783db5de0d937cd5402a265b1df6da2c513c41d7ddd28ce9b`)
- Extracted the 6 package showcase examples: `web_primitives_poc`, `firestore_odm_service`, `vibe_tracker`, `vibe_crm`, `vibe_saas`, and `vibe_game`.
- Added `Makefile`, GitHub Actions CI (`ubuntu-24.04` and `macos-15` using prebuilt Bitmunk), tag-triggered registry publish workflow, and `AGENTS.md`.
