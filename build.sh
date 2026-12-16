#!/bin/sh
# Build the site into public/ and regenerate public/cv.pdf, the file behind
# the "Download as PDF" button. Needs hugo and chromium on PATH.
set -eu
cd "$(dirname "$0")"

hugo

# Print a throwaway build whose asset URLs resolve from disk, so no web server
# is needed. It lives here, not in /tmp, because a snap chromium cannot read /tmp.
tmp=$(mktemp -d "$PWD/pdf-build.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
hugo --quiet --destination "$tmp" --baseURL "file://$tmp/"
chromium --headless --no-pdf-header-footer \
  --print-to-pdf="$PWD/public/cv.pdf" "file://$tmp/index.html"
