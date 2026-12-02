#!/usr/bin/env bash
set -euo pipefail

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$repo"
if [[ "$(dpkg --print-architecture)" != amd64 ]]; then
    printf '%s\n' 'This package requires an amd64 build environment.' >&2
    exit 1
fi

# Stage on the Linux filesystem so the package gets the requested file modes.
stage="$(mktemp -d)"
trap 'rm -r -- "$stage"' EXIT
mkdir -p dist
install -d -m 0755 "$stage/DEBIAN" "$stage/usr/local/bin" "$stage/usr/share/doc/helloworld"
chmod 0755 "$stage"

set -x
gcc -std=c17 -Wall -Wextra -O2 src/linux/helloworld.c -o "$stage/usr/local/bin/helloworld"
install -m 0644 packaging/debian/control "$stage/DEBIAN/control"
install -m 0644 README.md docs/user_guide.txt "$stage/usr/share/doc/helloworld/"
dpkg-deb --root-owner-group --build "$stage" dist/helloworld_Taha_Ramadan.deb
