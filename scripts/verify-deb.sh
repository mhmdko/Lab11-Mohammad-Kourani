#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
echo '$ bash scripts/build-deb.sh'
bash scripts/build-deb.sh
echo '$ dpkg -i dist/helloworld_Mohammad_Kourani.deb'
dpkg -i dist/helloworld_Mohammad_Kourani.deb
echo '$ dpkg -l helloworld-mohammad-kourani'
dpkg -l helloworld-mohammad-kourani
echo '$ helloworld'
helloworld
test "$(helloworld)" = 'Hello, World from Mohammad_Kourani!'
helloworld --help
helloworld --version
set +e
helloworld --invalid
rc=$?
set -e
test "$rc" = 1
test -r /usr/share/doc/helloworld-mohammad-kourani/README.md
test -r /usr/share/doc/helloworld-mohammad-kourani/user_guide.txt
echo 'Linux greeting, options, error exit status and documentation: PASS'
