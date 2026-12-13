#!/bin/sh
set -eu

# Runs offline at install time inside org.gnome.Platform as root with all
# capabilities dropped. Unpack the release /app tree into /app/extra/app.

cd "${EXTRA_ROOT:-/app/extra}"

[ -f tuna-remote-x86_64.tar.gz ] || { echo "missing extra-data: tuna-remote-x86_64.tar.gz" >&2; exit 1; }
rm -rf app
mkdir -p app
bsdtar --no-same-owner -xf tuna-remote-x86_64.tar.gz -C app
rm -f tuna-remote-x86_64.tar.gz
[ -x app/bin/tuna-remote ] || { echo "missing bin/tuna-remote after unpack" >&2; exit 1; }
