# VS Code

VS Code configuration is stored in `config/vscode` and linked item by item
into the VS Code User dir: `settings.json`, `keybindings.json`, `mcp.json`
and each file in `snippets/`. The User dir is `~/.config/Code/User` on Linux
and `~/Library/Application Support/Code/User` on macOS. It is a real directory, so
VS Code state (`History/`, `workspaceStorage/`, `globalStorage/`) stays out
of the repo.

`setup.sh` migrates the old whole-directory symlink: it replaces the link
with a real directory and moves the state files into it. Close VS Code
before running it.

The terminal integrated in VS Code and Cursor (`TERM_PROGRAM=vscode`) does
not start herdr or tmux.

## Extensions

Extensions are managed explicitly via a versioned list:

```
config/vscode/extensions.txt
```

Two helper scripts are provided.

Install extensions (dotfiles to machine):
```bash
bin/vscode/install-extensions.sh
```

Sync extensions (machine to dotfiles):
```bash
bin/vscode/sync-extensions.sh
```

Both scripts check if `code` is installed and are safe to run multiple times.
Extensions are not installed automatically by `setup.sh`. Cursor installs
from this same list via `bin/cursor/install-extensions.sh`. See
[Cursor](cursor.md).

## MCP servers

`config/vscode/mcp.json` is a symlink into the shared MCP source of truth.
See [AI-assisted tooling](ai-shared.md).

---

[Back to README](../README.md)
