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

- **Pin directly from a GitHub tag:** Bypass registry lookup when pinning a specific tag and subdirectory:

  ```bash
  acorn add <package> --git https://github.com/bitmunk-ai/acorns --tag <package>-v<X.Y.Z> --subdir packages/<package>
  ```

## Repository Layout

- `index.json` — Static GitHub package index used automatically by `acorn` (`>= 0.6.4`) as a fallback when `acorns.bitmunk.ai` is unreachable from restricted sandboxes or firewalls.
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
