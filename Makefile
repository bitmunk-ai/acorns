ACORN ?= acorn

PACKAGES := bm_base64 bm_json bm_nb3 bm_odm bm_web_kit bm_web_game
EXAMPLES := web_primitives_poc firestore_odm_service vibe_tracker vibe_crm vibe_saas vibe_game

.PHONY: verify test test-packages test-examples

verify:
	@for p in $(PACKAGES); do \
		echo "Verifying packages/$$p..."; \
		$(ACORN) verify packages/$$p --json || exit 1; \
	done
	@for e in $(EXAMPLES); do \
		echo "Verifying examples/$$e..."; \
		$(ACORN) verify examples/$$e --json || exit 1; \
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
