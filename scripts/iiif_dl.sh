#!/usr/bin/env bash
# Download a range of page images from a National Archives catalog IIIF path.
#
# Usage: iiif_dl.sh <url-template> <outdir> <first> <last> [step] [size]
#   url-template  an image URL from the record page with the 5-digit image number
#                 replaced by {N} and the size segment replaced by {SIZE}, e.g.
#   'https://catalog.archives.gov/iiif/3/<encoded-path>-{N}.jpg/full/{SIZE}/0/default.jpg'
#   step          1 = every image; 40 = every 40th (for sampling)   default 1
#   size          '1600,' for text recognition, 'max' for the full scan   default '1600,'
#
# Skips files that already exist. Prints FAIL <n> for images that did not download.
set -euo pipefail
tpl=$1; out=$2; first=$3; last=$4; step=${5:-1}; size=${6:-1600,}
mkdir -p "$out"
export tpl out size
seq -f "%05g" "$first" "$step" "$last" | xargs -P 6 -n 1 bash -c '
  n=$0; f="$out/$n.jpg"
  [ -s "$f" ] && exit 0
  url=${tpl//\{N\}/$n}; url=${url//\{SIZE\}/$size}
  curl -sf --retry 2 -o "$f" "$url" || echo "FAIL $n"
'
