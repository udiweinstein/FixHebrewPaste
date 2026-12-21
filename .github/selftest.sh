#!/bin/bash
# בדיקות עצמיות לאפליקציה הבנויה — התוצאות מופיעות גם כהערות (annotations) בהרצה
set -e
BIN=FixHebrewPaste.app/Contents/MacOS/FixHebrewPaste

note() { local msg="${2//$'\n'/%0A}"; echo "::notice title=${LABEL:+$LABEL: }$1::$msg"; }

note "Version" "$($BIN --version) — $(lipo -archs "$BIN") — macOS $(sw_vers -productVersion)"

HTML_OUT="$(printf '<p>הפרויקט ב-GitHub הוא JS Paint (Pixel-perfect).</p>' | $BIN --cli-html)"
echo "$HTML_OUT"
note "HTML fix" "$HTML_OUT"

UPD_OUT="$($BIN --check-update)"
echo "$UPD_OUT"
note "Update check" "$UPD_OUT"
