# Terminal

kitty, zsh and tmux. herdr has its own doc: [herdr](herdr.md).

## Shell startup

```mermaid
flowchart TD
    open([new zsh]) --> env[options, history, PATH, asdf shims]
    env --> plugins[clone missing plugins:<br/>TPM, completions, autosuggestions,<br/>syntax highlighting, pure]
    plugins --> local[source ~/.zsh_env and ~/.aliases]
    local --> check{inside tmux, herdr<br/>or VS Code terminal?}
    check -->|yes| prompt([pure prompt])
    check -->|no| has{herdr installed?}
    has -->|yes| herdr[start herdr]
    has -->|no| tmux[tmux new-session -A -s main]
```

- `~/.zsh_env` is local only: work variables, tokens, machine paths.
- `EDITOR` is `nvim`.

## kitty

`config/kitty/kitty.conf` with `themes/dracula.conf`.

## tmux

`tmux/tmux.conf` plus modules in `tmux/modules/`:

| Module | Does |
|---|---|
| `colorscheme.conf` | Dracula status bar |
| `snippets.conf` | Snippet picker popup |

Plugins via TPM: vim-tmux-navigator, tmux-sensible, tmux-fzf.

Keys: see [Keys](keys.md#tmux).

### Clipboard

`copy-command` is `xclip` on Linux, `clip.exe` on WSL and `pbcopy` on macOS. It covers `y`, mouse drag
and double click. See [Keys](keys.md#copying).

## Snippets

`C-a o` opens an fzf popup over `snippets/*.snip` and pastes the chosen
snippet into the current pane. Outside tmux, `bin/fzf/snippet.sh` copies it to
the clipboard instead.

Each `## title` line in a `.snip` file starts a snippet. `snippets/env.snip`
is gitignored for local snippets.

---

[Back to README](../README.md)
