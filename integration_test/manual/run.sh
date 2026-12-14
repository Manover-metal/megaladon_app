#!/bin/bash
# integration_test/manual/run.sh integration_test/manual/<group>_test.dart <ios_device_id>
# Скриншоты: build/manual/<group>/<id>.png, итоги кейсов: build/manual/<group>/results.txt
set -u
cd "$(dirname "$0")/../.."
FILE=$1; DEV=$2; shift 2; G=$(basename "$FILE" _test.dart)
OUT=build/manual/$G; mkdir -p "$OUT"; : > "$OUT/results.txt"
flutter test "$FILE" -d "$DEV" "$@" 2>&1 | tee "$OUT/log.txt" |
  while IFS= read -r line; do
    [[ $line =~ SHOT:([A-Za-z0-9_-]+) ]] && xcrun simctl io "$DEV" screenshot "$OUT/${BASH_REMATCH[1]}.png" >/dev/null 2>&1
    [[ $line =~ (CASE:.*) ]] && echo "${BASH_REMATCH[1]}" >> "$OUT/results.txt"
  done
echo "results: $(grep -c PASS "$OUT/results.txt") pass, $(grep -c FAIL "$OUT/results.txt") fail"
