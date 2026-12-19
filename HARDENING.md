<!-- markdownlint-disable -->

# Hardening Report: reviewdog--action-yamllint/v1.26.4

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **reviewdog--action-yamllint/v1.26.4** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

The Docker action's runs.image uses a mutable tag instead of a SHA digest: `image: 'docker://ghcr.io/reviewdog/action-yamllint:v1.26.4'`. Pin it to an immutable digest, e.g. `docker://ghcr.io/reviewdog/action-yamllint@sha256:<digest> # v1.26.4`.

Locations:

- `action.yml:44`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses

**Notes:**

Pinned runs.image to docker://ghcr.io/reviewdog/action-yamllint:v1.26.4@sha256:c09f99179980862f9bb7091d15426253cc6393cde01315065146ceb5172ab9f8, keeping the docker:// scheme and tag inline.

