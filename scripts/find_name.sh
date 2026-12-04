#!/usr/bin/env bash
# Search text-recognition output (from scripts/ocr.swift) for a person.
#
# Usage: find_name.sh <ocr-out-dir> <SURNAME> [given-name-regex] [service-number-digits]
#   e.g. find_name.sh out SMITH 'JOHN|ARTHUR' 1234567
#
# Prints: files with surname hits, lines matching the given names, and lines
# matching the service number with any spacing or dashes. Text recognition on
# microfilm is rough, so treat hits as pages to open and read, and treat no
# hits as "not found by this search", never as "not there".
set -euo pipefail
dir=$1; sur=$2; given=${3:-}; num=${4:-}
G=/usr/bin/grep
echo "== pages with $sur (count per page)"
$G -HciE "\b$sur\b" "$dir"/*.txt | $G -v ':0$' || true
if [ -n "$given" ]; then
  echo "== lines with given name ($given)"
  $G -HiE "\b($given)\b" "$dir"/*.txt || true
fi
if [ -n "$num" ]; then
  pat=$(echo "$num" | sed 's/./&[ -]?/g')
  echo "== lines with service number $num"
  $G -HE "$pat" "$dir"/*.txt || true
fi
