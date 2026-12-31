# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Sonder is a dark theme inspired by Jon Blow's Emacs theme and the Witness theme for Sublime Editor. This monorepo holds one directory per supported tool; the VSCode theme is the original and the others are ports of it.

## Layout

- `vscode/`: VSCode extension. Theme in `themes/Sonder-color-theme.json`, manifest in `package.json`
- `zed/`: Zed extension (GPL-3.0, unlike the rest). Theme in `themes/sonder.json`, manifest in `extension.toml`
- `zellij/`: Zellij theme, `themes/sonder.kdl`
- `ghostty/`: Ghostty theme, `themes/sonder`
- `docs/`: website; `samples/`: code used for screenshots

The themes are maintained by hand, so a palette change in `vscode/` has to be ported to the others.

## Releasing

- `scripts/release.sh <theme> <version>`: bump the manifest, commit and tag `<theme>-v<version>`. Pushing the tag runs `.github/workflows/release.yml`
- `scripts/package.sh <theme> <version>`: build the release files into `dist/`, as the workflow does
- `DRY_RUN=1 scripts/publish-zed.sh <version> <commit>`: show the change the workflow would propose to Zed's registry
