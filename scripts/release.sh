#!/usr/bin/env bash
# Bump a theme's version, commit it and tag it. Pushing the tag releases it.
# Usage: scripts/release.sh <vscode|zed|zellij|ghostty> <version>
set -euo pipefail
cd "$(dirname "$0")/.."

theme=${1:?missing theme}
version=${2:?missing version}
tag="$theme-v$version"

if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "invalid version: $version" >&2
  exit 1
fi
if [[ $(git branch --show-current) != main ]]; then
  echo "releases are cut from main" >&2
  exit 1
fi
if [[ -n $(git status --porcelain) ]]; then
  echo "the working tree is not clean" >&2
  exit 1
fi
if git rev-parse -q --verify "refs/tags/$tag" >/dev/null; then
  echo "$tag already exists" >&2
  exit 1
fi

case $theme in
  vscode) (cd vscode && npm version --no-git-tag-version --allow-same-version "$version" >/dev/null) ;;
  zed)
    sed "s/^version = \".*\"$/version = \"$version\"/" zed/extension.toml >zed/extension.toml.tmp
    mv zed/extension.toml.tmp zed/extension.toml
    ;;
  zellij | ghostty) ;;
  *) echo "unknown theme: $theme" >&2; exit 1 ;;
esac

if [[ -n $(git status --porcelain) ]]; then
  git commit -am "release($theme): $version"
fi
git tag -a "$tag" -m "release($theme): $version"

echo "Release it with: git push origin main $tag"
