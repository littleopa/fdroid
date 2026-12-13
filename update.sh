#!/bin/sh
# Rebuild + sign the F-Droid index. Usage: ./update.sh [apk ...] (copies APKs into repo/ first)
set -e
cd "$(dirname "$0")"
[ $# -gt 0 ] && cp "$@" repo/
docker run --rm -v "$PWD":/repo -w /repo \
  -v /root/.config/fdroid-repo:/keys -v /root/.config/fdroid-repo/config.yml:/repo/config.yml \
  fdroidserver-local fdroid update --create-metadata --pretty --use-date-from-apk
