# tmux

A small tmux config in `.config/tmux/tmux.conf`, set up to work well with Neovim. Tested with tmux 3.4.

Install with GNU stow from the repo root: `stow -d dotfiles -t ~ tmux`

## Settings

| Section | Setting | Why |
|---|---|---|
| Neovim | `escape-time 10` | The default 500ms delay makes `<Esc>` in Neovim feel laggy |
| Neovim | `focus-events on` | Lets Neovim notice files that changed outside it (`autoread`) |
| Neovim | `default-terminal tmux-256color` + `RGB` feature | True colour inside tmux |
| Quality of life | `mouse on` | Click a pane to focus it, drag borders to resize, scroll with the wheel |
| Quality of life | `base-index 1`, `pane-base-index 1` | Numbering starts at 1, so numbers match the keyboard |
| Quality of life | `renumber-windows on` | Closing a window leaves no gap in the numbers |
| Quality of life | `history-limit 50000` | Longer scrollback |
| Quality of life | `mode-keys vi` | vi keys in copy mode |
| Clipboard | `copy-command` = `wl-copy` (Wayland) or `xclip -selection clipboard` (X11) | Copies (`y` or a mouse drag) go to the system clipboard, even in terminals like GNOME Terminal that ignore OSC 52 |

The prefix is `Ctrl-a` instead of the default `Ctrl-b`, because it's easier to reach. In the shell, `Ctrl-a` normally moves to the start of the line; press it twice (`Ctrl-a Ctrl-a`) to send it through.

## Keymaps

`prefix` = **`Ctrl-a`**. Press it, let go, then press the key.

| Key | Action |
|---|---|
| `prefix h/j/k/l` | Move to the pane left / down / up / right |
| `prefix [` | Enter copy mode (default) |
| `v` (copy mode) | Start selecting |
| `y` (copy mode) | Copy the selection to the system clipboard and leave copy mode |
| Mouse drag | Select and copy to the system clipboard when you let go |

These tmux defaults stay the same: `prefix %` splits left/right, `prefix "` splits top/bottom, `prefix c` opens a new window, `prefix d` detaches.

With mouse mode on, hold `Shift` to select text with your terminal's own selection.

## Reloading

The config has no reload key. After editing it, run:

```
tmux source ~/.config/tmux/tmux.conf
```
