# Changelog

All notable changes to official Acorn packages and showcase examples in `bitmunk-ai/acorns` are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and each package follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html) independently with `<pkg>-v<X.Y.Z>` Git tags.

## [Unreleased] - 2026-12-30

### Removed

- Removed temporary monolithic `index.json` and `make verify-index` in favor of Go-style direct GitHub resolution (`acorn add github.com/bitmunk-ai/acorns/packages/<pkg>@<X.Y.Z>`) in Bitmunk `0.6.5`.

## [bm_odm-v0.3.0] - 2026-12-30

### Added

- Added a backwards-compatible, non-stuttered public API to `bm_odm` `0.3.0` (`41a8f073dee1ae8b876284b7516e488dde15f1b394498beeba398d811511d228`):
  - `src/lib.bm`: `version()`, 12 non-generic type aliases (`Db`, `Tx`, `Write`, `Query`, `Filter`, `Order`, `Transform`, `Index`, `ErrKind`, `Backend`, `Dialect`, `Dir`), and delegates for `env_auth` (`from_env`, `memory`, `memory_with_dialect`, `emulator`, `gcp_named`, `gcp_with_token`, `resolve_env_config`), `types` (`new_id`, `now_ms`, `col`, `col_indexed`, `col_typed`, `subcol`, `subcol_typed`, `err_prefix`, `classify_err`, `rpc_err`, `doc_path`), and `odm` (`get`, `get_required`, `get_many`, `get_many_map`, `create`, `add`, `put`, `put_cas`, `patch`, `delete`, `query`, `count`, `write_create`, `write_put`, `write_put_cas`, `write_transform`, `write_delete`, `commit_writes`, `tx_begin`, `tx_cleanup`, `tx_get`, `tx_commit`).
  - `src/query_api.bm`: query, index, and cursor helpers (`query_where`, `on_index`, `with_cursor`, `index2`, `index3`, `effective_orders`, `export_indexes_json`, `validate_query`, `cursor_encode`, `cursor_decode`), filters (`eq_str`, `eq_int`, `eq_bool`, `eq_dec`, `not_eq_str`, `lt_int`, `lte_int`, `gt_int`, `gte_int`, `lt_dec`, `lte_dec`, `gt_dec`, `gte_dec`, `gte_time`, `lte_time`, `in_str`, `not_in_str`, `array_contains_str`, `array_contains_any_str`, `is_null`, `is_not_null`), orders (`asc`, `desc`), and transforms (`set_str`, `set_int`, `set_dec`, `set_bool`, `unset`, `inc_int`, `inc_dec`, `server_time`, `array_union_str`, `array_remove_str`).
- Kept all existing `odm_*` functions and `Odm*` types intact with zero duplicate `pub` symbol names across `packages/bm_odm/src/`.

### Changed

- Bumped `packages/bm_odm/acorn.bm` and `odm_version()` to `0.3.0` (`bm_odm/0.3.0`) and re-locked `examples/firestore_odm_service/acorn.lock.json`.

## [bm_web_game-v0.1.0] - 2026-12-27

### Added

- Extracted arcade game helpers into a dedicated `bm_web_game` `0.1.0` package built on `bm_web_kit` `0.6.0`:
  - `src/lib.bm` (`game_version`), `src/game.bm` (`RngStep`, `rng_seed_from_day`, `rng_next`, `@verified clamp_coord`, `@verified manhattan_dist`, `@verified verify_arcade_score`), `src/leaderboard.bm` (`sanitize_handle`, `issue_run_ticket`, `verify_run_ticket`, `record_ranked_score`, `top_ranked_scores`, `clear_scores`), and `src/ui.bm` (`arcade_shell_css`, `arcade_hud_stat`, `arcade_canvas_stage`, `arcade_touch_dpad`).
- Updated `examples/vibe_game` to depend on `bm_web_game` (with explicit transitive capability grant to `bm_web_kit`), re-locked all 6 showcase examples, and added `bm_web_game` to `Makefile` and CI.

## [bm_web_kit-v0.6.0] - 2026-12-27

### Removed

- Removed `packages/bm_web_kit/src/game.bm` (moved to `bm_web_game`).

### Changed

- Bumped `packages/bm_web_kit/acorn.bm` and `kit_version()` in `packages/bm_web_kit/src/lib.bm` to `0.6.0` (`fb5c5bc043451c7bf59bb980e94300d8f166b46c8388429ac52f23679671e9cd`).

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
