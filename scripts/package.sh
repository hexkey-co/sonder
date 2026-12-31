#!/usr/bin/env bash
# Build the release files of a theme into dist/.
# Usage: scripts/package.sh <vscode|zed|zellij|ghostty> <version>
set -euo pipefail
cd "$(dirname "$0")/.."

theme=${1:?missing theme}
version=${2:?missing version}

# Zellij and Ghostty themes have no manifest, their version lives only in the tag.
case $theme in
  vscode) manifest=$(node -p 'require("./vscode/package.json").version') ;;
  zed) manifest=$(sed -n 's/^version = "\(.*\)"$/\1/p' zed/extension.toml) ;;
  zellij | ghostty) manifest=$version ;;
  *) echo "unknown theme: $theme" >&2; exit 1 ;;
esac

if [[ $manifest != "$version" ]]; then
  echo "$theme manifest is at $manifest, expected $version" >&2
  exit 1
fi

rm -rf dist
mkdir dist

case $theme in
  vscode)
    (cd vscode && npm ci && npm run package -- --out "../dist/sonder-$version.vsix")
    ;;
  zed) cp zed/themes/sonder.json dist/ ;;
  zellij) cp zellij/themes/sonder.kdl dist/ ;;
  ghostty) cp ghostty/themes/sonder dist/ ;;
esac
