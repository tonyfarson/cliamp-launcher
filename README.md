---
type: readme
status: active
project: cliamp-launcher
created: 2026-08-31
updated: 2026-08-31
---

# cliamp-launcher

A dedicated desktop launcher for [cliamp](https://github.com/bjarneo/cliamp), the retro
terminal music player: opens it in its own branded window instead of showing a generic
terminal icon in your taskbar/dock.

## What It Does

- A `.desktop` entry that runs cliamp inside [Alacritty](https://alacritty.org) with an
  explicit window class, so your taskbar/dock shows cliamp's own icon instead of
  Alacritty's generic one
- A `cliamp://` URL scheme handler

## How It Works

`Terminal=true` on a `.desktop` entry just hands off to whatever terminal your desktop is
configured with — the taskbar then shows *that terminal's* icon, not cliamp's, since a
window's class comes from the terminal process, not the app running inside it. This
launcher instead runs `alacritty --class=cliamp -T cliamp -e cliamp` directly and sets
`StartupWMClass=cliamp` on the `.desktop` entry, so your window manager maps the running
window back to this launcher's icon.

## Requirements

- `cliamp` on your `PATH` (`~/.local/bin` is the usual place)
- [Alacritty](https://alacritty.org)
- ImageMagick (`magick` or `convert`), only needed for `install.sh`

## Installation

```sh
git clone https://github.com/tonyfarson/cliamp-launcher.git
cd cliamp-launcher
./install.sh
```

### Uninstall

```sh
./install.sh uninstall
```

## Known Limitation

cliamp doesn't support attaching to an already-running session as a live view. If cliamp
is already running in the background — for instance via a companion tool like
[plasma_cliamp](https://github.com/tonyfarson/plasma_cliamp)'s widget — opening this
launcher starts a second, completely independent playback session rather than sharing the
existing one, despite cliamp logging a `cliamp is already running` warning; it doesn't
actually block on it. There's no fix inside cliamp for this (no "attach to existing
session" mode in its CLI); a launcher-side fix — check whether a session is already live
and stop it first, so exactly one exists at a time — is a reasonable direction but isn't
implemented here yet.

## See Also

[plasma_cliamp](https://github.com/tonyfarson/plasma_cliamp) — a KDE Plasma widget for
cliamp (playback controls, channel picker, live spectrum visualizer). Split into its own
repo since a `.desktop` launcher and a Plasma widget are different kinds of things, and
the widget is meant for submission to store.kde.org, where it needs to stand on its own.

## Credits

All credit for cliamp itself belongs to [bjarneo](https://github.com/bjarneo) and its
contributors — this repo contributes no player code, just a `.desktop` entry and an icon.
Source, issues, and the real README: **[github.com/bjarneo/cliamp](https://github.com/bjarneo/cliamp)**.

## License

MIT — see [LICENSE](LICENSE). Covers this repo's launcher and icon only, not cliamp itself
— see its repo for its license.
