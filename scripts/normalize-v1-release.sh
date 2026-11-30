#!/usr/bin/env bash
set -euo pipefail
test "$(git rev-parse HEAD)" = "$GITHUB_SHA"
test "$(git ls-remote origin refs/heads/main | cut -f1)" = "$GITHUB_SHA"
test "$(cat VERSION)" = 1.0.0 || exit 0
tag=v1.0.0
old=2c67a539ce0880f75c74a1be72a65a64b0363bc8
raw=$(git ls-remote --refs origin "refs/tags/$tag" | cut -f1)
if [[ -z "$raw" || "$raw" = "$GITHUB_SHA" ]]; then exit 0; fi
test "$raw" = "$old"
if gh release view "$tag" >/dev/null 2>&1; then gh release delete "$tag" --yes; fi
git push --force-with-lease="refs/tags/$tag:$raw" origin ":refs/tags/$tag"
test -z "$(git ls-remote --refs origin "refs/tags/$tag")"
