<!-- markdownlint-disable -->

# Hardening Report: reviewdog--action-yamllint/v1.26.3

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **reviewdog--action-yamllint/v1.26.3** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

The Docker action's runs.image uses a mutable tag rather than a SHA digest: `image: 'docker://ghcr.io/reviewdog/action-yamllint:v1.26.3'`. Pin it to an immutable digest instead, e.g. `docker://ghcr.io/reviewdog/action-yamllint@sha256:<digest> # v1.26.3`.

Locations:

- `action.yml:45`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses

**Notes:**

Pinned runs.image to docker://ghcr.io/reviewdog/action-yamllint:v1.26.3@sha256:29bb50a7be97d9eab68af791aa2f69a4bc93c489fcf631f29247f34cd9ce6df6, keeping the docker:// scheme and tag inline.

