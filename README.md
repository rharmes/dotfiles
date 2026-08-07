# Ross' dotfiles

The shareable parts of my Mac configuration. This is a **snapshot**, exported
occasionally from the private repo that actually configures my machines — where
everything is symlinked into place and kept current.

What's here:

- **`.zshrc`** — interactive shell config: history tuning, aliases, and small
  functions (`killport`, `server`, `dataurl`, …), plus the Starship prompt hookup.
- **`Brewfile`** — everything Homebrew installs on my machines: CLI tools, fonts,
  GUI apps, and Mac App Store entries, with a comment on what each is for.
- **`macos-defaults.sh`** — macOS `defaults` for a new machine: keyboard repeat,
  Finder, trackpad, UI sounds, with an opt-in section of extras.
- **`Clear Dark.terminal`** — my Terminal.app profile (colors + Hack font).
- **`.config/lsd/`** — config and a Cobalt-inspired theme for
  [lsd](https://github.com/lsd-rs/lsd).
- **`claude/global-CLAUDE.md`** — my user-level [Claude Code](https://claude.com/claude-code)
  instructions: git/PR workflow, engineering defaults, task-list mechanics.
- **`claude/CLAUDE-web-template.md`** — the starting `CLAUDE.md` for a new web
  project.
- **`.prettierrc`** — my Prettier defaults.

Take whatever's useful.
