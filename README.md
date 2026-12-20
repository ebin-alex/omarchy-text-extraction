# Text extraction (OCR) — Omarchy plugin

[![Install from the Omarchy Plugin Marketplace](https://img.shields.io/badge/Omarchy%20Plugin%20Marketplace-ebinalex.text--extracti-teal)](https://plugins.omarchy.org/plugin.html?id=ebinalex.text-extraction)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A bar widget for the Omarchy shell. Click it, drag a rectangle over any part of
the screen, and the text inside that region is recognized with OCR and copied
to your clipboard. A notification confirms the copy.

It is a thin button over Omarchy's own `omarchy capture text` command, so it
behaves exactly like the built-in OCR capture.

**Listed on the marketplace:** [plugins.omarchy.org/plugin.html?id=ebinalex.text-extraction](https://plugins.omarchy.org/plugin.html?id=ebinalex.text-extraction)

## Install

With the Omarchy plugin CLI:

```bash
omarchy plugin add https://github.com/ebin-alex/omarchy-text-extraction --enable
```

The widget is added to the right side of the bar by default. To place it
manually:

```bash
omarchy bar put ebinalex.text-extraction --section right
```

## Requirements

- Omarchy 4.5 or newer (uses `omarchy capture text`, `BarIconButton`, and
  `Commons.Translations`).
- `tesseract` for the OCR itself, plus the screen-capture tools Omarchy already
  ships (`hyprpicker`, `slurp`, `grim`, `wl-copy`). Tesseract is part of an
  Omarchy install; if it is missing:

  ```bash
  omarchy-pkg-add tesseract
  ```

- Optional: set `OMARCHY_OCR_LANGS` (for example `eng+deu`) to recognize more
  languages. The default is `eng`.

## Usage

- **Left click** the bar icon: the screen freezes, drag the area to read, and
  the recognized text goes to the clipboard. Press `Esc` to cancel.
- Hover the icon to see the tooltip.

## Update

```bash
omarchy plugin update ebinalex.text-extraction
```

## Remove

```bash
omarchy plugin remove ebinalex.text-extraction
```

## License

MIT — see [LICENSE](LICENSE).
