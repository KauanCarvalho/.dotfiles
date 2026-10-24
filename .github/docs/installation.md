# Installation

`bin/setup.sh` links files from this repo into `$HOME`. The repo must live at
`~/.dotfiles`; the script clones it there when missing.

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/KauanCarvalho/.dotfiles/main/bin/setup.sh)"
```

Review the script before running it.

---

## Setup flow

```mermaid
flowchart TD
    start([setup.sh]) --> clone{~/.dotfiles exists?}
    clone -->|no| gitclone[git clone]
    clone -->|yes| home
    gitclone --> home[home dotfiles<br/>zshrc, aliases, gemrc, ...]
    home --> configs[config/* to ~/.config/*]
    configs --> tmux[tmux.conf]
    tmux --> herdr[herdr config.toml]
    herdr --> vscode[VS Code User dir]
    vscode --> cursor[Cursor]
    cursor --> claude[Claude Code]
    claude --> done([done])
```

Safe to run multiple times. For each target:

| Target state | Action |
|---|---|
| Symlink to the right source | Skipped (`already linked`) |
| Symlink elsewhere | Replaced |
| Real file or directory | Moved to `<name>_backup_<timestamp>`, then linked |
| Missing | Linked |

---

## What gets linked

| Source | Target | Mode |
|---|---|---|
| `zshrc`, `aliases`, `asdfrc`, `default-gems`, `gemrc`, `gitattributes`, `gitconfig`, `gitignore`, `solargraph.yml` | `~/.<name>` | file |
| `config/<name>` (kitty, nvim) | `~/.config/<name>` | whole dir |
| `tmux/tmux.conf` | `~/.tmux.conf` | file |
| `herdr/config.toml` | `~/.config/herdr/config.toml` | file |
| `config/vscode` settings, keybindings, mcp, snippets | `~/.config/Code/User/` | per item |
| `ai/cursor/*`, `config/vscode` settings, keybindings, snippets | `~/.cursor/`, `~/.config/Cursor/User/` | per item |
| `ai/claude/settings.json`, `CLAUDE.md`, `statusline-command.sh`, `commands/`, `agents/`, `skills/` | `~/.claude/` | per item |

Per item means the target directory is real and each file inside is a
symlink, so local extras can sit next to shared ones. See
[Local-only extras](local-overrides.md).

### Git identity

`gitconfig` sets the global ignore and attributes files and includes
`~/.gitconfig.local`, which holds `user.name`, `user.email` and anything
machine specific. On first run, an existing real `~/.gitconfig` is moved to
`~/.gitconfig.local` before linking.

---

## Requirements

Debian-based Linux (Debian, Ubuntu, antiX).

```bash
bin/install-packages.sh
```

Installs the missing commands with apt, then herdr with its official
installer. Commands already on `PATH` are skipped.

| Command | apt package | Used by |
|---|---|---|
| `git`, `zsh`, `curl` | same name | everything |
| `tmux` | `tmux` | multiplexer |
| `nvim` | `neovim` | editor |
| `kitty` | `kitty` | terminal |
| `fzf` | `fzf` | snippet picker, tmux-fzf |
| `xclip` | `xclip` | tmux clipboard |
| `jq` | `jq` | statusline, `install-mcp.sh`, `:FormatJSON` |
| `rg` | `ripgrep` | telescope live grep |
| `make` | `make` | telescope-fzf-native build |
| `herdr` | none, official installer | multiplexer |

Not covered by the script:

- `claude`
- `asdf`, for Ruby and Go. `tmuxinator` comes from `default-gems`.
- JetBrainsMono Nerd Font, used by kitty.

zsh plugins (pure, autosuggestions, syntax highlighting, completions) and tmux
TPM are cloned by `zshrc` on first start.

---

## After setup

These scripts are not run by `setup.sh`.

```mermaid
flowchart LR
    setup([setup.sh done]) --> p[bin/claude/install-plugins.sh]
    setup --> m[bin/claude/install-mcp.sh]
    setup --> h[herdr integration install claude]
    setup --> v[bin/vscode/install-extensions.sh]
    setup --> c[bin/cursor/install-extensions.sh]
    setup --> g[bin/go/install-tools.sh]
```

| Script | Does |
|---|---|
| `bin/claude/install-plugins.sh` | Adds marketplaces, installs Claude plugins |
| `bin/claude/install-mcp.sh` | Registers MCP servers in Claude Code |
| `herdr integration install claude` | Installs the herdr hook script in `~/.claude/hooks` |
| `bin/vscode/install-extensions.sh` | Installs VS Code extensions |
| `bin/cursor/install-extensions.sh` | Installs Cursor extensions |
| `bin/go/install-tools.sh` | Installs gopls, dlv, golangci-lint |

---

## Cleanup

Finds `<name>_backup_<timestamp>` entries in the directories `setup.sh`
writes to (`~`, `~/.config`, `~/.claude`, `~/.cursor` and their linked
subdirectories). Symlink backups are removed after confirmation. Real file
backups are only listed, for manual review.

```bash
bin/clean_backups.sh
```

---

[Back to README](../README.md)
