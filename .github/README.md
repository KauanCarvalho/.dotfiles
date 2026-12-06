# Dotfiles

Personal dotfiles for a keyboard-driven, terminal-first workflow on Debian-based
Linux and macOS. One repo keeps the home and work machines on the same setup.

Everything here is public. Secrets and work-specific config live outside the
repo, see [Local-only extras](docs/local-overrides.md).

---

## How it fits together

```mermaid
flowchart LR
    kitty[kitty] --> zsh[zsh]
    zsh -->|outside herdr and tmux| herdr[herdr<br/>prefix C-b]
    zsh -.->|herdr not installed| tmux
    herdr --> ws1[workspace: work]
    herdr --> ws2[workspace per repo]
    ws1 --> tmux[tmux<br/>prefix C-a]
    tmux --> apps[app sessions<br/>tmuxinator]
    ws2 --> claude[claude panes]
    ws2 --> shell[shell panes]
```

- kitty opens zsh. zsh starts herdr, or tmux when herdr is missing.
- herdr holds one workspace per project and shows the state of each agent.
- tmux runs inside a herdr pane for app sessions.
- Claude runs in herdr panes, not inside tmux, so herdr can track it.

Details: [Terminal](docs/terminal.md), [herdr](docs/herdr.md) and [Keys](docs/keys.md).

---

## What's included

| Area | Tools | Doc |
|---|---|---|
| Shell | zsh, pure prompt, aliases, autosuggestions, syntax highlighting | [Terminal](docs/terminal.md) |
| Terminal | kitty, Dracula theme | [Terminal](docs/terminal.md) |
| Multiplexer | herdr on top, tmux inside | [herdr](docs/herdr.md), [Terminal](docs/terminal.md) |
| Editors | VS Code (daily), Neovim (quick edits, commits, conflicts), Cursor | [VS Code](docs/vscode.md), [Cursor](docs/cursor.md) |
| AI | Claude Code, Cursor, shared `AGENTS.md` and MCP servers | [Claude Code](docs/claude-code.md), [AI shared](docs/ai-shared.md) |
| Languages | Ruby (gems), Go (gopls, dlv, golangci-lint), asdf | [Go tooling](docs/go-tooling.md) |
| Snippets | fzf picker inside tmux | [Terminal](docs/terminal.md#snippets) |

All themes use Dracula: kitty, tmux, herdr and Neovim.

---

## Installation

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/KauanCarvalho/.dotfiles/main/bin/setup.sh)"
```

See [Installation](docs/installation.md) for what gets linked, requirements and
the manual steps after setup.

---

## Repository structure

```
.github/           README and docs/
ai/                AI assistant config
  AGENTS.md        shared instructions for every AI tool
  claude/          Claude Code (settings, CLAUDE.md, agents, commands, skills, plugins)
  cursor/          Cursor (mcp.json, rules)
  mcp/servers.json shared MCP servers
bin/               helper scripts
  setup.sh         links everything into $HOME
  install-packages.sh  apt or brew packages and herdr
  claude/          plugins and MCP install/sync
  cursor/          extension install
  vscode/          extension install/sync
  go/              Go tools install
  fzf/snippet.sh   snippet picker
config/            linked into ~/.config (kitty, nvim, vscode)
herdr/             herdr config.toml
tmux/              tmux.conf and modules (colorscheme, snippets)
snippets/          *.snip files for the snippet picker
zshrc, aliases     shell
gemrc, default-gems, solargraph.yml   Ruby
default-go-tools   Go tools list
asdfrc             asdf
gitconfig, gitignore, gitattributes   global git config
```

---

## Documentation

| Doc | Scope |
|---|---|
| [Installation](docs/installation.md) | Setup flow, linked paths, requirements, manual steps, cleanup |
| [Keys](docs/keys.md) | herdr, tmux and copy shortcuts in one place |
| [Terminal](docs/terminal.md) | kitty, zsh startup, tmux, clipboard, snippets |
| [herdr](docs/herdr.md) | Install, layout with tmux, agents, CLI |
| [Claude Code](docs/claude-code.md) | Config, plugins, MCP |
| [AI shared](docs/ai-shared.md) | Shared `AGENTS.md` and MCP servers across tools |
| [Cursor](docs/cursor.md) | MCP, rules, editor settings, extensions |
| [VS Code](docs/vscode.md) | Config, extensions, MCP |
| [Go tooling](docs/go-tooling.md) | gopls, dlv, golangci-lint |
| [Local-only extras](docs/local-overrides.md) | Machine and work overrides that never enter the repo |

---

## License

[GPL-3.0](../LICENSE)
