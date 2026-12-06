# Keys

`C-x` means hold Ctrl and press `x`. A prefix key is pressed and released
before the action key: `C-b v` is Ctrl+b, release, then `v`.

| Layer | Prefix | Scope |
|---|---|---|
| herdr | `C-b` | Workspaces, tabs, panes, agents |
| tmux | `C-a` | Sessions, windows and panes inside a herdr pane |
| kitty | none, `Ctrl+Shift` chords | Outer terminal |

## How a key travels

```mermaid
flowchart LR
    key([key press]) --> kitty[kitty]
    kitty -->|Ctrl+Shift chords| kittyact[kitty action]
    kitty --> herdr[herdr]
    herdr -->|C-b + key| herdract[herdr action]
    herdr --> pane{pane runs tmux?}
    pane -->|no| app[shell, claude, nvim]
    pane -->|yes| tmux[tmux]
    tmux -->|C-a + key or root key| tmuxact[tmux action]
    tmux --> app2[shell, nvim, app]
```

herdr takes `C-b` before anything inside the pane sees it. tmux root keys
(no prefix) only work inside tmux.

---

## herdr

### Panes

| Key | Action |
|---|---|
| `C-b v` | Split side by side |
| `C-b -` | Split top and bottom |
| `C-b h` `j` `k` `l` | Focus left, down, up, right |
| `C-b tab` / `C-b shift+tab` | Next / previous pane |
| `C-b z` | Zoom |
| `C-b x` | Close pane |
| `C-b r` | Resize mode, `h j k l` to resize, `esc` to leave |
| `C-b shift+p` | Rename pane |

### Tabs

| Key | Action |
|---|---|
| `C-b c` | New tab |
| `C-b n` / `C-b p` | Next / previous tab |
| `C-b 1..9` | Go to tab |
| `C-b shift+t` | Rename tab |
| `C-b shift+x` | Close tab |

### Workspaces and agents

| Key | Action |
|---|---|
| `C-b shift+n` | New workspace |
| `C-b w` | Workspace picker |
| `C-b g` | Go to (navigator) |
| `C-b shift+w` | Rename workspace |
| `C-b shift+d` | Close workspace |
| `C-b shift+g` | New git worktree |
| `C-b o` | Go to the agent behind the last notification |
| `C-b b` | Toggle sidebar |

### General

| Key | Action |
|---|---|
| `C-b [` | Copy mode |
| `C-b e` | Edit scrollback in `$EDITOR` |
| `C-b s` | Settings |
| `C-b shift+r` | Reload config |
| `C-b q` | Detach, everything keeps running |
| `C-b ?` | Help |

### Copy mode (`C-b [`)

| Key | Action |
|---|---|
| `h j k l`, `w b e`, `W B E` | Move |
| `{` `}` | Paragraph up / down |
| `C-u` / `C-d`, `PageUp` / `PageDown` | Half page / page |
| `/` `?` then `n` `N` | Search forward / backward, repeat |
| `v` or `Space` | Start selection |
| `y` or `Enter` | Copy |
| `q` or `Esc` | Leave |

`C-b` keeps its prefix meaning in copy mode, so use `C-u` or `PageUp` to
scroll up.

---

## tmux

### Panes and windows (prefix `C-a`)

| Key | Action |
|---|---|
| `C-a v` | Split side by side |
| `C-a h` | Split top and bottom |
| `C-a x` | Kill pane |
| `C-a z` | Zoom |
| `C-a b` | Break pane into a window |
| `C-a j` | Join pane from another window |
| `C-a c` | New window |
| `C-a n` / `C-a p` | Next / previous window |
| `C-a 1..9` | Go to window |
| `C-a l` | Last window |
| `C-a ,` | Rename window |
| `C-a C-k` | Clear history |
| `C-a C-l` | Clear screen |

### Sessions

| Key | Action |
|---|---|
| `C-a S` | Choose session |
| `C-a N` | New named session |
| `C-a d` | Detach |
| `C-a (` / `C-a )` | Previous / next session |

### Without prefix

| Key | Action |
|---|---|
| `C-h` `C-j` `C-k` `C-l` | Focus pane (passes through to nvim and fzf) |
| `C-z` | Zoom pane |
| `Shift+arrows` | Resize by 1 or 2 |
| `Ctrl+arrows` | Resize by 5 or 10 |
| `Ctrl+Alt+arrows` | Swap pane |

### Tools

| Key | Action |
|---|---|
| `C-a o` | Snippet picker |
| `C-a F` | tmux-fzf menu |
| `C-a r` | Reload config |
| `C-a I` / `C-a U` | Install / update TPM plugins |

### Copy mode (`C-a [` or `C-a C-[`)

| Key | Action |
|---|---|
| `h j k l`, `w b e` | Move |
| `v` | Start selection |
| `C-v` | Toggle block selection |
| `y` | Copy to clipboard |
| `q` | Leave |

---

## Copying

| Where | Keyboard | Mouse |
|---|---|---|
| herdr pane | `C-b [`, `v`, move, `y` | Drag or double click, copied on release |
| tmux inside herdr | `C-a [`, `v`, move, `y` | Drag or double click, copied on release |
| Anywhere | none | `Shift`+drag, then `Ctrl+Shift+C` (kitty selection) |

Paste with `Ctrl+Shift+V`.

herdr does not forward OSC 52 from panes, so tmux copies through
`copy-command` (`xclip`, `clip.exe` on WSL, `pbcopy` on macOS) instead of `set-clipboard`.

---

## Listing the live bindings

```bash
tmux list-keys -T prefix      # C-a bindings
tmux list-keys -T root        # bindings without prefix
tmux list-keys -T copy-mode-vi
herdr --default-config        # herdr defaults, under [keys]
```

Inside herdr, `C-b ?` shows the active bindings.

---

[Back to README](../README.md)
