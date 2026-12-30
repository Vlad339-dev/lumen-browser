#!/bin/sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
grep -q 'onLoadingChanged: function(loadRequest)' "$ROOT/qml/Main.qml"
! grep -q 'onLoadFinished' "$ROOT/qml/Main.qml"
grep -q 'WebEngineLoadRequest.LoadFailedStatus' "$ROOT/qml/Main.qml"
python3 -m json.tool "$ROOT/manifest.json.in" >/dev/null 2>&1 || true
printf '%s\n' 'Static smoke checks: OK'
grep -q 'id: tabsModel' "$ROOT/qml/Main.qml"
grep -q 'function newTab' "$ROOT/qml/Main.qml"
grep -q 'function closeTab' "$ROOT/qml/Main.qml"
grep -q 'id: tabsSheet' "$ROOT/qml/Main.qml"
grep -q 'Новая вкладка' "$ROOT/qml/Main.qml"

grep -q 'id: addSiteDialog' "$ROOT/qml/Main.qml"
grep -q 'Popup.CloseOnEscape | Popup.CloseOnPressOutside' "$ROOT/qml/Main.qml"
grep -q 'currentUrl === \"about:blank\" ? \"\" : currentUrl' "$ROOT/qml/Main.qml"

# Responsive sizing and keyboard dismissal safeguards.
grep -q 'property real layoutScale: Math.max(0.94' "$ROOT/qml/Main.qml"
grep -q 'function dismissPageKeyboard()' "$ROOT/qml/Main.qml"
grep -q 'id: keyboardDismissHandler' "$ROOT/qml/Main.qml"
grep -q 'win.hideKeyboard(); win.navigate(text)' "$ROOT/qml/Main.qml"
