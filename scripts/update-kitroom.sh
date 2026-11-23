#!/usr/bin/env bash
# Points Casks/kitroom.rb at the latest Kitroom release (version + DMG checksums).
# Reads only public release data. Prints "updated <version>" when the cask changed.
set -euo pipefail
cd "$(dirname "$0")/.."

tag=$(gh api repos/dev-aiden/kitroom/releases/latest --jq .tag_name)
version=${tag#v}
[[ ${version} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "unexpected tag: ${tag}" >&2
  exit 1
}

sums=$(gh release download "${tag}" --repo dev-aiden/kitroom --pattern SHA256SUMS.txt --output -)
sum_of() { awk -v f="kitroom-${version}-mac-$1.dmg" '$2 == f { print $1 }' <<<"${sums}"; }
arm=$(sum_of arm64)
intel=$(sum_of x64)
[[ ${arm} =~ ^[0-9a-f]{64}$ && ${intel} =~ ^[0-9a-f]{64}$ ]] || {
  echo "checksums not found for ${version}" >&2
  exit 1
}

cask=Casks/kitroom.rb
sed -i.bak -E \
  -e "s/^  version \".*\"/  version \"${version}\"/" \
  -e "s/^  sha256 arm:   \"[0-9a-f]+\"/  sha256 arm:   \"${arm}\"/" \
  -e "s/^         intel: \"[0-9a-f]+\"/         intel: \"${intel}\"/" \
  "${cask}"
rm -f "${cask}.bak"
git diff --quiet -- "${cask}" || echo "updated ${version}"
