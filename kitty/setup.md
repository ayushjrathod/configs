# Kitty + Zsh Setup

My kitty terminal and zsh autocomplete setup, including the wallpaper used as the terminal background.

## What's included

| File | Goes to | Purpose |
| --- | --- | --- |
| `kitty.conf` | `~/.config/kitty/kitty.conf` | Kitty theme, font, transparency, background image, tab bar |
| `itachiTerminal.png` | `~/.config/kitty/itachiTerminal.png` | Terminal background wallpaper (5800x3197) |
| `.zshrc` | `~/.zshrc` | Zsh completion, autosuggestions, fzf-tab, syntax highlighting, aliases |
| `.zprofile` | `~/.zprofile` | Adds `~/.local/bin` to `PATH` |

All autocomplete is handled by zsh; kitty only provides terminal-level shell integration.

## Requirements

Arch Linux packages:

```bash
sudo pacman -S kitty zsh zsh-completions zsh-autosuggestions \
  zsh-syntax-highlighting fzf ttf-hack-nerd
yay -S fzf-tab   # AUR
```

`fzf-tab` is installed from the AUR in my setup. The font used in `kitty.conf` is **Hack Nerd Font** (package `ttf-hack-nerd`).

## Install

```bash
git clone https://github.com/ayushjrathod/configs.git
cd configs

mkdir -p ~/.config/kitty
cp kitty/kitty.conf ~/.config/kitty/kitty.conf
cp kitty/itachiTerminal.png ~/.config/kitty/itachiTerminal.png
cp kitty/.zshrc ~/.zshrc
cp kitty/.zprofile ~/.zprofile
```

Make zsh the default shell if it isn't already:

```bash
chsh -s /usr/bin/zsh
```

Then restart kitty (or run `exec zsh` in an existing shell).

> `.zshrc` contains a few personal paths/aliases (opencode, Claude account aliases, Google Cloud SDK). Remove or edit those if they don't apply to you.

## Kitty configuration highlights

- **Shell integration**: enabled by default in kitty 0.51+, not set explicitly in `kitty.conf`. Gives prompt marks, cwd/title tracking, scroll-to-prompt (`kitty_mod+z` / `kitty_mod+x`), and `kitty` CLI completions.
- **Remote control**: `allow_remote_control yes` (`kitten @` works).
- **Font**: Hack Nerd Font, size 11.
- **Cursor**: beam, thickness 2.5.
- **Background**: `itachiTerminal.png` (path is relative to the kitty config directory), scaled layout, 0.8 opacity, dynamic background opacity enabled.
- **Window**: 10px padding, `titlebar-only` decorations, no confirmation on close, audio bell off.
- **Tabs**: powerline style at the top, dark background, active/inactive tab colors.
- **Palette**: Tokyo Night-ish foreground/background (`#a9b1d6` / `#1a1b26`) with custom ANSI colors.

If you want a different wallpaper, drop it in `~/.config/kitty/` and update `background_image` in `kitty.conf`.

## Zsh autocomplete and shell setup

### History
- `~/.zsh_history`, 50,000 entries, deduplicated, shared across shells (`HIST_IGNORE_ALL_DUPS`, `HIST_REDUCE_BLANKS`, `HIST_VERIFY`, `SHARE_HISTORY`).

### Completion engine
- `compinit` with `zsh-completions` (already in Arch's site-functions `fpath`).
- Menu select, case-insensitive + partial-word matching, colored grouped descriptions, cached completions (`~/.cache/zsh/zcompcache`).
- `AUTO_CD`, `AUTO_MENU`, `COMPLETE_IN_WORD`, `ALWAYS_TO_END`, `EXTENDED_GLOB`.
- `Shift-Tab` cycles the completion menu backwards.
- Google Cloud CLI completion sourced if `~/google-cloud-sdk/completion.zsh.inc` exists.

### Inline autosuggestions (`zsh-autosuggestions`)
Grey inline suggestions from history + completion, max buffer size 40.

| Key | Action |
| --- | --- |
| `Ctrl-Space` | Accept whole suggestion |
| `Alt-Enter` | Accept and execute suggestion |
| `Ctrl-f` | Accept one word |

### Fuzzy completion menu (`fzf-tab`)
Turns the completion menu into an fzf picker:

- 60% height, bordered, inline info
- `Tab` accepts
- `/` triggers continuous mode
- Preview for `cd|ls|cat|bat|nvim|vim|code` arguments and `systemctl` units

### Syntax highlighting
- `zsh-syntax-highlighting`, sourced last as required.

## Keybindings cheat sheet

| Key | Action |
| --- | --- |
| `Tab` | Complete / open fzf-tab picker |
| `Shift-Tab` | Previous completion item |
| `Ctrl-Space` | Accept inline autosuggestion |
| `Alt-Enter` | Accept and run inline autosuggestion |
| `Ctrl-f` | Accept one word of autosuggestion |
| `kitty_mod+z` / `kitty_mod+x` | Scroll to previous / next shell prompt (kitty shell integration) |
| `Ctrl-Shift-T` | New tab |
| `Ctrl-Shift-Q` | Close tab |
| `Ctrl-Shift-W` | Close window |

## Verify after install

```bash
kitty --version
echo "$KITTY_SHELL_INTEGRATION"   # should be "enabled" inside kitty
zsh -n ~/.zshrc                   # syntax check
```

In a fresh zsh prompt you should see:

- Grey inline history suggestions as you type.
- A fuzzy, bordered modal opened by `Tab` on completions.
- Colored commands via zsh-syntax-highlighting.
- The wallpaper/theme from kitty.

## Versions this was captured from

- kitty `0.51.1-1`
- zsh `5.9.2-1`
- zsh-autosuggestions `0.7.1-1`
- zsh-syntax-highlighting `0.8.0-2`
- zsh-completions `0.36.0-1`
- fzf `0.75.0-1`
- fzf-tab `1.3.0-2` (AUR)
