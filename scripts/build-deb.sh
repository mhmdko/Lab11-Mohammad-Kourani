#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build/linux dist
stage=$(mktemp -d /tmp/lab11-deb.XXXXXX)
trap 'rm -rf "$stage"' EXIT
chmod 755 "$stage"
mkdir -p "$stage/DEBIAN" "$stage/usr/local/bin" "$stage/usr/share/doc/helloworld-mohammad-kourani"
gcc -std=c11 -Wall -Wextra -Werror -O2 -o build/linux/helloworld src/linux/helloworld.c
install -m 755 build/linux/helloworld "$stage/usr/local/bin/helloworld"
install -m 644 README.md user_guide.txt "$stage/usr/share/doc/helloworld-mohammad-kourani/"
install -m 644 packaging/debian/control "$stage/DEBIAN/control"
chmod 755 "$stage/DEBIAN"
dpkg-deb --root-owner-group --build "$stage" dist/helloworld_Mohammad_Kourani.deb
dpkg-deb --info dist/helloworld_Mohammad_Kourani.deb
dpkg-deb --contents dist/helloworld_Mohammad_Kourani.deb
