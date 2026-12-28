#!/bin/sh
# Puts packages into the release "packages". Usage: ./publish.sh FOLDER
# FOLDER is out/os/packages of ArkNAS: signed .pkg files, and the .json lists that name them.
# Packages go first and are compared, then the lists, so that no list names what isn't there.
# Older packages stay, because servers with an older kernel still need theirs.
set -eu
R=pingpongshow/arknas-plugins; T=packages; cd "${1:?which folder?}"
gh release view $T -R $R >/dev/null 2>&1 || gh release create $T -R $R --latest --title Packages --notes "The files that ArkNAS loads by itself. See the [description](https://github.com/$R#readme)."
there() { gh api "repos/$R/releases/tags/$T" --jq '.assets[]|.name+" "+.digest'; }
sum() { echo "$1 sha256:$(shasum -a 256 "$1" | cut -d' ' -f1)"; }
had=$(there)
for f in *.pkg *.json; do
  s=$(sum "$f"); if echo "$had" | grep -qxF "$s"; then echo "there already: $f"; continue; fi
  case $f in *.pkg) ! echo "$had" | grep -q "^$f " || { echo "$f is there with other content. A new package needs a new version"; exit 1; };; esac
  gh release upload $T -R $R --clobber "$f"
  there | grep -qxF "$s" || { echo "$f didn't arrive as it is here"; exit 1; }
  echo "added: $f"
done
