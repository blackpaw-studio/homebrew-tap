#!/usr/bin/env bash
# Point a cask file at the latest leo-v* release of blackpaw-studio/leo-app.
# Usage: update-leo-app-cask.sh <cask.rb>    (needs gh and jq; gh reads GH_TOKEN)
# Rewrites only the version and sha256 lines, and only when the version changed,
# so a second run is a no-op. LEO_APP_RELEASE_JSON overrides the lookup (testing).
set -euo pipefail

cask="${1:?usage: $0 <cask.rb>}"
repo="blackpaw-studio/leo-app"
asset="Leo.dmg"

release_json="${LEO_APP_RELEASE_JSON:-}"
if [ -z "$release_json" ]; then
  # Newest non-draft, non-prerelease leo-v* release (the repo may hold other tags).
  release_json="$(gh api "repos/$repo/releases?per_page=30" --jq \
    '[.[] | select((.tag_name | startswith("leo-v")) and (.draft | not) and (.prerelease | not))][0]')"
fi

tag="$(jq -r '.tag_name // empty' <<<"$release_json")"
[ -n "$tag" ] || { echo "no leo-v* release found" >&2; exit 1; }
version="${tag#leo-v}"
digest="$(jq -r --arg a "$asset" '[.assets[] | select(.name == $a)][0].digest // empty' <<<"$release_json")"
sha="${digest#sha256:}"
[[ "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "bad version: $version" >&2; exit 1; }
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "no sha256 digest for $asset on $tag" >&2; exit 1; }

current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
if [ "$current" = "$version" ]; then
  echo "already at $version"
  exit 0
fi

tmp="$(mktemp)"
sed -e "s/^  version \".*\"$/  version \"$version\"/" \
    -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask" >"$tmp"
cat "$tmp" >"$cask"
rm -f "$tmp"
echo "updated $current -> $version"
