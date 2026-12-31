#!/usr/bin/env bash
# Bumps the spec and README when upstream Clarity Browser releases a newer version.
# Upstream tags are names like OFFICIAL, so the version is read from
# build.gradle.kts at the latest release tag.
set -euo pipefail
cd "$(dirname "$0")/.."

UPSTREAM=CarlMaxwell/Clarity-Browser
SPEC=clarity-browser-linux.spec
API=${API_URL:-https://api.github.com/repos/$UPSTREAM/releases/latest}
RAW=${RAW_URL:-https://raw.githubusercontent.com/$UPSTREAM}

auth=()
[ -z "${GITHUB_TOKEN:-}" ] || auth=(-H "Authorization: Bearer $GITHUB_TOKEN")

tag=$(curl -fsSL "${auth[@]}" "$API" | jq -er .tag_name)
ref=$(jq -rn --arg t "$tag" '$t|@uri')
new=$(curl -fsSL "$RAW/$ref/app/build.gradle.kts" |
    sed -nE 's/^[[:space:]]*versionName[[:space:]]*=[[:space:]]*"([^"]*)".*/\1/p')

# The value comes from outside and goes into a spec file: accept digits and dots only.
[[ $new =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "unexpected version: '$new'" >&2; exit 1; }

old=$(awk '$1=="Version:" {print $2}' "$SPEC")
if [ "$new" = "$old" ] || [ "$(printf '%s\n' "$old" "$new" | sort -V | tail -1)" != "$new" ]; then
    echo "Up to date (spec $old, upstream $new)"
    exit 0
fi

if [ "${1:-}" = --check ]; then
    echo "Newer release: $old -> $new"
    [ -z "${GITHUB_OUTPUT:-}" ] || echo "version=$new" >>"$GITHUB_OUTPUT"
    exit 0
fi

echo "Updating $old -> $new"
entry="* $(LC_ALL=C date -u '+%a %b %d %Y') TwoTimeMilestone4 - $new-1\n- Update to upstream Clarity Browser $new\n"
sed -i -E \
    -e "s/^(Version:[[:space:]]+).*/\1$new/" \
    -e "s/^(Release:[[:space:]]+)[0-9]+/\11/" \
    -e "s/^%changelog$/%changelog\n$entry/" "$SPEC"
sed -i -E \
    -e "s/^# clarity-browser-linux .*/# clarity-browser-linux $new/" \
    -e "s/clarity-browser-linux-[0-9.]+-[0-9]+\*/clarity-browser-linux-$new-1*/g" \
    -e "s/(made for \()[0-9.]+(\))/\1$new\2/" README.md

[ -z "${GITHUB_OUTPUT:-}" ] || echo "version=$new" >>"$GITHUB_OUTPUT"
