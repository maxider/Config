# tmux keybindings

`prefix` = **`Ctrl-a`**. Press it, let go, then press the key.

**Bold** keys are set in [tmux.conf](.config/tmux/tmux.conf); the rest are tmux 3.4 defaults.

## General

| Key | Action |
|---|---|
| **`prefix Ctrl-a`** | Send `Ctrl-a` to the program (e.g. start of line in the shell) |
| `prefix ?` | List all keybindings |
| `prefix :` | Command prompt |
| `prefix r` | Redraw the screen (does not reload the config) |

## Sessions

| Key | Action |
|---|---|
| `prefix d` | Detach |
| `prefix s` | Pick a session from a list |
| `prefix $` | Rename the session |
| `prefix (` / `prefix )` | Previous / next session |
| `prefix L` | Last used session |

## Windows

| Key | Action |
|---|---|
| `prefix c` | New window |
| `prefix 1`–`9` | Go to window by number |
| `prefix n` / `prefix p` | Next / previous window |
| `prefix w` | Pick a window from a list |
| `prefix ,` | Rename the window |
| `prefix .` | Move the window to another number |
| `prefix &` | Close the window (asks first) |

## Panes

| Key | Action |
|---|---|
| `prefix %` | Split left/right |
| `prefix "` | Split top/bottom |
| **`prefix h/j/k/l`** | Move to the pane left / down / up / right |
| `prefix` + arrow | Same, with the arrow keys |
| `prefix ;` | Last used pane |
| `prefix o` | Next pane |
| `prefix q` | Show pane numbers; press one to jump there |
| `prefix z` | Zoom the pane / undo zoom |
| `prefix Ctrl`+arrow | Resize by 1 |
| `prefix Alt`+arrow | Resize by 5 |
| `prefix Space` | Next layout |
| `prefix {` / `prefix }` | Swap with the previous / next pane |
| `prefix !` | Move the pane to its own window |
| `prefix x` | Close the pane (asks first) |

`prefix l` replaces the tmux default (last used window).

## Copy mode

| Key | Action |
|---|---|
| `prefix [` | Enter copy mode |
| `prefix ]` | Paste the last tmux copy |
| `h/j/k/l`, `w`, `b`, `e` | Move as in vim |
| `g` / `G` | Top / bottom of the scrollback |
| `Ctrl-u` / `Ctrl-d` | Half a page up / down |
| `/` / `?` | Search down / up |
| `n` / `N` | Next / previous match |
| **`v`** | Start selecting |
| `V` | Select whole lines |
| `Ctrl-v` | Switch to block selection |
| **`y`** | Copy to the system clipboard and leave copy mode |
| `q` | Leave copy mode |

## Mouse

| Action | Result |
|---|---|
| Click a pane or window name | Go to it |
| Drag a pane border | Resize |
| Wheel | Scroll |
| **Drag over text** | Select, then copy to the system clipboard on release |
| Double / triple click | Copy the word / line |
| `Shift`+drag | Use the terminal's own selection |
