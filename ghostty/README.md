<p align="center">
  <img src="static/logo.png" width=100/>
</p>

# Sonder Ghostty Theme

A dark theme focused on the essentials.

A [Ghostty](https://ghostty.org) port from https://github.com/jmg-duarte/sonder.

## Installation

Copy the theme into Ghostty's theme directory:

```sh
mkdir -p ~/.config/ghostty/themes
cp themes/sonder ~/.config/ghostty/themes/sonder
```

Then select it in your Ghostty config:

```
theme = sonder
```

Reload the configuration (`⌘⇧,` on macOS) to apply it. Note that Ghostty only
looks for themes under `~/.config/ghostty/themes`, even on macOS where the
config file itself may live in `~/Library/Application Support`.

## Notes

Sonder ships no `terminal.ansi*` colours, so the sixteen palette slots are
mapped from its UI and syntax palette. Where Sonder defines a genuinely
brighter variant it is used verbatim — `10` is its diff-inserted green, `11` its
git-modified yellow, `13` its type purple. The remaining brights are their
normal counterpart lifted 10% in lightness at constant hue and saturation.

`palette = 0` is Sonder's border colour rather than its background, so text
printed in black stays visible.

`background` is Sonder's panel colour (`#131313`) rather than its editor
background (`#191919`), which lets the terminal sit flush against the bars of
[sonder-zellij](https://github.com/jmg-duarte/sonder-zellij).

`selection-background` is Sonder's `#045677a0` — translucent in VS Code —
composited over that background, since terminal selections have no alpha.
