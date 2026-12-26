#!/usr/bin/env bash
set -euo pipefail
version=${GITHUB_REF_NAME:?}
pattern='^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-([0-9A-Za-z-]+)(\.[0-9A-Za-z-]+)*)?(\+([0-9A-Za-z-]+)(\.[0-9A-Za-z-]+)*)?$'
[[ $version =~ $pattern ]] || exit 1
pre=${version%%+*}
if [[ $pre == *-* ]]; then
  IFS=. read -ra ids <<< "${pre#*-}"
  for id in "${ids[@]}"; do [[ ! $id =~ ^0[0-9]+$ ]] || exit 1; done
fi
for target in pico pico2; do
  printf '[%s] Building %s\n' "$(date -u +%FT%T.%3NZ)" "$target"
  make check TARGET="$target" VERSION="$version"
done
(cd build && sha256sum *.uf2 > SHA256SUMS)
args=()
[[ $pre != *-* ]] || args+=(--prerelease)
gh release create "$version" build/*.uf2 build/SHA256SUMS --verify-tag --generate-notes "${args[@]}"
