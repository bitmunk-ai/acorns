# bitmunk-ai/acorns

Official Acorn packages and showcase examples for the [Bitmunk](https://github.com/bitmunk-ai/bitmunk) programming language.

Every package directory contains only `acorn.bm`, `acorn.lock.json`, and `src/` so its deterministic SHA-256 Merkle hash remains stable and verifiable against the [Acorn Registry](https://acorns.bitmunk.ai).

## Packages

| Package | Version | Git Tag | SHA-256 Merkle Hash |
| --- | --- | --- | --- |
| `bm_base64` | `0.1.1` | `bm_base64-v0.1.1` | `6ef2722c8a972f151ecaa4747a5777707d46c7b69ce54cd274c641a3c1c37dd8` |
| `bm_json` | `0.1.1` | `bm_json-v0.1.1` | `3c100a24476eec531c0a3883d6a0d5d97c6921baa9aea8ae55ff727811f67d58` |
| `bm_nb3` | `0.1.1` | `bm_nb3-v0.1.1` | `5fff8206af50e6c213b66c72877bf2a03db0f76048462a738b68e24e3dfbc111` |
| `bm_odm` | `0.2.0` | `bm_odm-v0.2.0` | `c829d413c3f38bc0ab632726a4ca72aed03aaa8d9365c927efb05bfc69b495d4` |
| `bm_web_kit` | `0.5.1` | `bm_web_kit-v0.5.1` | `8452fcb2b5db9d93f35456caaed816de18de3f21f35e76ae3ba80bc616df1730` |

- **`bm_base64`**: Base64 / URL-safe Base64 codec and data URI helpers.
- **`bm_json`**: Pure-Bitmunk JSON encoder and decoder.
- **`bm_nb3`**: SVG and media client helpers.
- **`bm_odm`**: Typed Firestore / in-memory ODM with capability isolation and query linting.
- **`bm_web_kit`**: HTTP responses, HTML/UI components, typed RPC (`POST /rpc/<proc>`), URL/SQL helpers, sessions, and `Secret<Str>` auth utilities.

## Showcase Examples

All showcase examples live under `examples/` and depend on local packages via `path: "../../packages/bm_*"`:

- `examples/web_primitives_poc` — Typed web primitives, collections, and order routes (`bm_json`, `bm_web_kit`).
- `examples/firestore_odm_service` — Ledger service backed by `bm_odm` and `bm_web_kit`.
- `examples/vibe_tracker` — Habit/streak tracker web app (`bm_json`, `bm_web_kit`).
- `examples/vibe_crm` — Deal CRM and AI lead triage app (`bm_json`, `bm_web_kit`).
- `examples/vibe_saas` — SaaS billing and extractor app (`bm_json`, `bm_web_kit`).
- `examples/vibe_game` — Browser game backend (`bm_json`, `bm_web_kit`).

## Local Verification

Install the prebuilt Bitmunk toolchain (`bitmunk` + `acorn`):

```bash
curl -fsSL https://github.com/bitmunk-ai/bitmunk/releases/latest/download/install.sh | sh
```

Then verify manifests/lockfiles and run all package and example tests:

```bash
make verify test
```

You can override the `acorn` binary path with `make ACORN=/path/to/acorn verify test`.

## Publishing

Packages are released independently with `<pkg>-v<X.Y.Z>` Git tags. Pushing a matching tag triggers [`.github/workflows/publish.yml`](.github/workflows/publish.yml), which verifies, tests, and publishes the package metadata and Merkle hash to `https://acorns.bitmunk.ai` using the `ACORN_PUBLISH_TOKEN` secret.
