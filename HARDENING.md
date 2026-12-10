<!-- markdownlint-disable -->

# Hardening Report: reviewdog--action-yamllint/v1.25.4

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **reviewdog--action-yamllint/v1.25.4** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

The Docker action's runs.image uses a changeable tag instead of a SHA256 digest: `image: 'docker://ghcr.io/reviewdog/action-yamllint:v1.25.4'`. Whoever controls the image can move that tag to different content, so what runs can change without notice. Pin it as ghcr.io/reviewdog/action-yamllint@sha256:<digest> # v1.25.4.

Locations:

- `action.yml:44`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses

**Notes:**

Pinned runs.image to its digest. The value is now docker://ghcr.io/reviewdog/action-yamllint:v1.25.4@sha256:5677c9275a40dffb736844c13e1e7e2279eba4cecf203ca819805b4a57161cd7, with the docker:// scheme and the tag kept inline.

