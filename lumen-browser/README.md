# Lumen Browser 0.0.1 — Full-featured mobile browser

Modern Qt 6 / Qt WebEngine browser for Ubuntu Touch 24.04.

Inspired by Firefox Mobile: calm dark UI, useful tools, privacy-friendly defaults.

## What’s new in 0.0.1

### Core browsing
- Multi-tab with private tabs (history & bookmarks skipped)
- Session restore (non-private tabs)
- Bottom toolbar (Home · Tabs · Bookmarks · Menu) — Firefox-style
- Address bar with HTTPS indicator & private-mode accent
- Progress bar, reload / stop, back / forward

### Power tools
- **Find in page** (Ctrl+F)
- **Downloads** panel with progress
- **Reader mode** (clean typography, hide chrome)
- **Force dark** for websites
- **Desktop site** toggle (desktop User-Agent)
- Basic tracker / ad iframe hiding
- Forced HTTPS option
- Page zoom 50–250 %

### Library
- Bookmarks with titles (not just URLs)
- History with titles + timestamps (up to 200)
- Home shortcuts + custom tiles (long-press to remove)
- Recent history strip on start page

### UX polish
- Responsive density for phone widths
- Soft animations on sheets
- Toast notifications
- Keyboard dismiss on outside tap
- Shortcuts: Ctrl+L/R/T/W/F/D, Alt+←/→, Esc
- DuckDuckGo / Google / Bing / Yandex / Startpage

## Build

```bash
clickable desktop   # desktop smoke test
clickable           # device click package
```

Requires Qt WebEngine QML modules (see `clickable.yaml`).

## Notes

- Private tabs do not write history or bookmarks; full process isolation is limited in pure-QML WebEngine.
- Downloads depend on Qt WebEngine download support on the target.
- Certificate errors are logged; permissive accept can be enabled in code if needed.
