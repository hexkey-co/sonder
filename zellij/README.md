<p align="center">
  <img src="static/logo.png" width=100/>
</p>

# Sonder Zellij Theme

A dark theme focused on the essentials.

A [Zellij](https://zellij.dev) port from https://github.com/jmg-duarte/sonder.

## Installation

Copy the theme into Zellij's theme directory:

```sh
mkdir -p ~/.config/zellij/themes
cp themes/sonder.kdl ~/.config/zellij/themes/sonder.kdl
```

Then select it in `~/.config/zellij/config.kdl`:

```kdl
theme "sonder"
```

Zellij reloads its configuration on save, so running sessions pick the theme up
without restarting.

## Notes

A Zellij theme only covers Zellij's own chrome — the tab bar, status bar, pane
frames and plugin panes. Everything printed *inside* a pane is coloured by the
terminal emulator, so pair this with
[sonder-ghostty](https://github.com/jmg-duarte/sonder-ghostty) for a full match.

Sonder defines no cyan of its own. The `#a5dcf2` used here is derived from its
`#04648B` find-match teal, lifted to the same lightness and saturation register
as its other accents so it doesn't read as a foreign colour.

Two colours depart from upstream Sonder on purpose. The foreground is pure
white rather than Sonder's `#e3e3e3`, which reads sharper against the dark
`#131313` chrome, and the cyan is brightened to match it.

Active ribbons — the focused tab and mode indicator — reuse Sonder's badge
styling exactly: `#2b2b2b` on `#B794F6`.

Requires Zellij 0.41 or newer, which introduced this theme format.
