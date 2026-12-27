# AGENTS.md — `bitmunk-ai/acorns` Instructions

This repository hosts official Acorn packages (`packages/bm_*`) and showcase examples (`examples/*`) for the Bitmunk language.

## 1. Repository Layout & Merkle Integrity

- `packages/` — Official standalone Acorn packages: `bm_base64`, `bm_json`, `bm_nb3`, `bm_odm`, `bm_web_kit`.
- `examples/` — Runnable showcase examples consuming local packages via `path: "../../packages/bm_*"`: `web_primitives_poc`, `firestore_odm_service`, `vibe_tracker`, `vibe_crm`, `vibe_saas`, `vibe_game`.
- **Do NOT add extra files (such as `README.md` or notes) inside `packages/<pkg>/`.** Acorn's `manifest_dir_merkle_sha256` hashes every file in the package directory except `.git`, `target`, and `.bitmunk` (including `acorn.lock.json`). Extra files alter the published SHA-256 Merkle hash.

## 2. Per-Package SemVer & `CHANGELOG.md` Rule

Every package is versioned independently following [Semantic Versioning](https://semver.org/spec/v2.0.0.html) (`MAJOR.MINOR.PATCH`). When changing any package under `packages/<pkg>/`:

1. Bump `version` in `packages/<pkg>/acorn.bm` (and any version constant inside `packages/<pkg>/src/` if present).
2. Re-lock every affected consumer under `examples/*`:
   ```bash
   acorn lock examples/<example>
   ```
3. Verify and test the entire repository:
   ```bash
   make verify test
   ```
4. Update [`CHANGELOG.md`](CHANGELOG.md) following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) with a dated heading for the released package tag (e.g., `## [bm_web_kit-v0.5.1] - YYYY-MM-DD`).
5. Tag the release as `<pkg>-v<X.Y.Z>` (e.g., `bm_web_kit-v0.5.1`). Pushing `*-v*` triggers [`.github/workflows/publish.yml`](.github/workflows/publish.yml), which verifies, tests, and publishes the package using `ACORN_PUBLISH_TOKEN`.

Packages must NOT tie their version numbers or HTTP response headers to the Bitmunk compiler version.

## 3. Bitmunk `.bm` & `acorn.bm` Conventions

- **Zero prose comments**: `//` and `/* ... */` are lex errors (`E_PROSE_COMMENT_BANNED`). Use `@intent("...")` and `@desc("...")` attributes instead.
- Strict `let` (immutable) vs `var` (mutable).
- Explicit `return` on all non-`Unit` paths and explicit `yield` in multi-statement value blocks.
- Explicit type arguments on empty maps: `Map.new<Str, V>()`.
- Mandatory non-tautological inline `test "..." { ... }` blocks for every non-`main` function.
- Keep files within manifest `arch` caps (`max_file_lines: 500`, `max_fn_lines: 100`, `max_file_ast_nodes: 3500`, `max_clone_stmts: 8`).
- Type all tokens, API keys, and secrets as `Secret<Str>` and unwrap only inside `Secret.expose` under `uses { secret.expose }`.

## 4. Git Commit Identity Rule

Always author and commit Git changes as the repository maintainer (`David Tabachnikov <618947+nethunter@users.noreply.github.com>`), never as `Antigravity <noreply@github.com>`:

```bash
git config --global user.name "David Tabachnikov"
git config --global user.email "618947+nethunter@users.noreply.github.com"
```

## 5. Git Commit Messages (The 7 Rules)

Every commit MUST follow [the seven rules of a great Git commit message](https://cbea.ms/git-commit/):

1. Separate subject from body with a blank line.
2. Limit the subject line to 50 characters.
3. Capitalize the subject line.
4. Do not end the subject line with a period.
5. Use the imperative mood in the subject line.
6. Wrap the body at 72 characters.
7. Use the body to explain *what* and *why* vs. *how*.
