<!-- markdownlint-disable -->

# Hardening Report: reviewdog--action-yamllint/v1.26.2

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **reviewdog--action-yamllint/v1.26.2** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

action.yml is a docker action whose runs.image is a mutable tag, not a SHA digest: `image: 'docker://ghcr.io/reviewdog/action-yamllint:v1.26.2'`. Whoever controls the registry can move that tag to a different image without any change here. Fix: pin it by digest, e.g. ghcr.io/reviewdog/action-yamllint@sha256:<digest> # v1.26.2.

Locations:

- `action.yml:45`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses

**Notes:**

Pinned runs.image to docker://ghcr.io/reviewdog/action-yamllint:v1.26.2@sha256:6330c3b52d2e57363a761154a0fc688de7354155451c448592aa2cb5431021c2, keeping the docker:// scheme and the tag inline.

