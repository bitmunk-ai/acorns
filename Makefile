ACORN ?= acorn

PACKAGES := bm_base64 bm_json bm_nb3 bm_odm bm_web_kit bm_web_game
EXAMPLES := web_primitives_poc firestore_odm_service vibe_tracker vibe_crm vibe_saas vibe_game

.PHONY: verify verify-index test test-packages test-examples

verify: verify-index
	@for p in $(PACKAGES); do \
		echo "Verifying packages/$$p..."; \
		$(ACORN) verify packages/$$p --json || exit 1; \
	done
	@for e in $(EXAMPLES); do \
		echo "Verifying examples/$$e..."; \
		$(ACORN) verify examples/$$e --json || exit 1; \
	done

verify-index:
	@echo "Verifying index.json Merkle hashes..."
	@for p in $(PACKAGES); do \
		VER="$$(sed -n 's/^[[:space:]]*version:[[:space:]]*"\([^"]*\)".*/\1/p' "packages/$$p/acorn.bm" | head -n1)"; \
		DRY="$$($(ACORN) publish "packages/$$p" --repo "https://github.com/bitmunk-ai/acorns" --tag "$${p}-v$${VER}" --subdir "packages/$$p" --dry-run)"; \
		SHA="$$(printf '%s' "$$DRY" | sed -n 's/.*"merkle_sha256":"\([0-9a-f]\{64\}\)".*/\1/p')"; \
		grep -q "\"merkle_sha256\": \"$$SHA\"" index.json || { echo "error: index.json missing/stale sha256 $$SHA for $$p@$$VER" >&2; exit 1; }; \
	done

test: test-packages test-examples

test-packages:
	@for p in $(PACKAGES); do \
		echo "Testing packages/$$p..."; \
		$(ACORN) test packages/$$p --json || exit 1; \
	done

test-examples:
	@for e in $(EXAMPLES); do \
		echo "Testing examples/$$e..."; \
		$(ACORN) test examples/$$e --json || exit 1; \
	done
