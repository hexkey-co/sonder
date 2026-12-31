#!/usr/bin/env bash
# Open a PR that updates the theme in Zed's extension registry.
# Usage: scripts/publish-zed.sh <version> <commit>
#
# Needs GH_TOKEN to be able to push to $FORK and open PRs. With DRY_RUN=1, only
# show the registry change.
set -euo pipefail

version=${1:?missing version}
commit=${2:?missing commit}

REGISTRY=zed-industries/extensions
FORK=jmg-duarte/extensions
SOURCE=https://github.com/hexkey-co/sonder.git
ID=sonder-theme
submodule="extensions/$ID"
branch="update-$ID-$version"

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
git clone --quiet "https://github.com/$REGISTRY.git" "$dir"
cd "$dir"

# The registry used to track jmg-duarte/sonder-zed, where the extension was at the root.
git config -f .gitmodules "submodule.$submodule.url" "$SOURCE"
ID=$ID VERSION=$version perl -0pi -e '
  s{^\[\Q$ENV{ID}\E\]\n.*?(?=\n\n|\n*\z)}{[$ENV{ID}]\nsubmodule = "extensions/$ENV{ID}"\npath = "zed"\nversion = "$ENV{VERSION}"}ms
    or die "$ENV{ID} is not in extensions.toml\n"
' extensions.toml
git add .gitmodules extensions.toml
git update-index --cacheinfo "160000,$commit,$submodule"

if [[ -n ${DRY_RUN:-} ]]; then
  git diff --cached
  exit
fi

git config user.name "$(gh api user --jq '.name // .login')"
git config user.email "$(gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"')"
git commit --quiet -m "Update $ID to v$version"

gh auth setup-git
git push --force "https://github.com/$FORK.git" "HEAD:refs/heads/$branch"
gh pr create --repo "$REGISTRY" --base main --head "${FORK%%/*}:$branch" \
  --title "Update $ID to v$version" \
  --body "Release notes:

https://github.com/hexkey-co/sonder/releases/tag/zed-v$version"
