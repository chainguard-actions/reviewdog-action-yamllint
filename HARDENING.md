<!-- markdownlint-disable -->

# Hardening Report: reviewdog--action-yamllint/v1.26.0

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **reviewdog--action-yamllint/v1.26.0** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

The Docker action points to a mutable image tag instead of an immutable SHA digest: `image: 'docker://ghcr.io/reviewdog/action-yamllint:v1.26.0'`. Anyone who can push to that tag can change the code this action runs. Pin it as `ghcr.io/reviewdog/action-yamllint@sha256:<digest> # v1.26.0`.

Locations:

- `action.yml:44`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses

**Notes:**

Pinned runs.image to docker://ghcr.io/reviewdog/action-yamllint:v1.26.0@sha256:7f7bc22abc4663f20ec95bb388c7340abda0f0bb0bf24e7cb42c815be3179d1f (digest from registry lookup), keeping the docker:// scheme and tag inline.

