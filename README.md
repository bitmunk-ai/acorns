# bitmunk-ai/acorns

Official Acorn packages (`packages/*`) and showcase examples (`examples/*`) for the [Bitmunk](https://github.com/bitmunk-ai/bitmunk) programming language, indexed live at **[acorns.bitmunk.ai](https://acorns.bitmunk.ai)**.

## Finding & Using Packages

- **Browse online:** Filter packages by category, required capabilities (`allow_uses`), AI profile, and verified SHA-256 Merkle digest at **[https://acorns.bitmunk.ai](https://acorns.bitmunk.ai)** (or [`https://acorns.bitmunk.ai/llms.txt`](https://acorns.bitmunk.ai/llms.txt) for coding agents).
- **Search from the CLI:**

  ```bash
  acorn search
  acorn search <query>
  acorn search <query> --json
  ```

- **Add a package:** Resolves metadata via `acorns.bitmunk.ai`, downloads the tagged GitHub tarball, verifies the SHA-256 Merkle tree into `~/.acorn/store/v1/`, and updates `acorn.bm` and `acorn.lock.json`:

  ```bash
  acorn add <package>
  acorn add <package>@<version>
  ```

- **Hydrate, verify, and inspect:** Restore locked dependencies on a fresh checkout or CI runner and audit dependency trees:

  ```bash
  acorn install
  acorn verify
  acorn tree
  ```

- **Install directly from GitHub (Go-style, works even when `acorns.bitmunk.ai` is blocked):**

  ```bash
  acorn add github.com/bitmunk-ai/acorns/packages/<package>@<X.Y.Z>
  ```

## `bm_odm` `0.3.0` Quick Example

Install `bm_odm` `0.3.0` (retains all legacy `odm_*` functions and `Odm*` types alongside the new non-stuttered API):

```bash
acorn add bm_odm@0.3.0
acorn add github.com/bitmunk-ai/acorns/packages/bm_odm@0.3.0
```

```bitmunk
let db: bm_odm.Db = bm_odm.memory("app-db", "unit_ns");
let items = bm_odm.col<Item>("items");
let _ = bm_odm.create<Item>(db, items, "i1", item)?;
let q: bm_odm.Query = bm_odm.query_where([bm_odm.eq_str("org_id", "acme")], [bm_odm.desc("created_at_ms")], 20);
let page = bm_odm.query<Item>(db, items, q)?;
```

(`query_where` avoids the reserved `where` keyword.)

## Repository Layout

- `packages/<package>/` — Contains `acorn.bm`, `acorn.lock.json`, and `src/` only so deterministic SHA-256 Merkle digests remain stable. Do not place extra files inside package directories.
- `examples/<example>/` — Runnable showcase applications wired against local packages via `../../packages/<package>`.

## Local Development & Publishing

Install the prebuilt Bitmunk toolchain (`bitmunk` + `acorn`):

```bash
curl -fsSL https://github.com/bitmunk-ai/bitmunk/releases/latest/download/install.sh | sh
```

Verify manifests/lockfiles and run all package and example tests:

```bash
make verify test
```

Test a single package directly:

```bash
acorn test packages/<package> --json
```

Override the `acorn` binary path with `make ACORN=/path/to/acorn verify test`.

Packages are released independently using `<package>-v<X.Y.Z>` Git tags. Pushing a matching tag triggers [`.github/workflows/publish.yml`](.github/workflows/publish.yml), which verifies, tests, and publishes the package metadata and Merkle digest to `https://acorns.bitmunk.ai` via `acorn publish` and the `ACORN_PUBLISH_TOKEN` secret.
