# herdr

[herdr](https://herdr.dev) is the top-level multiplexer. It groups panes into
workspaces and tracks the state of each AI agent. tmux runs inside a herdr
pane.

## Install

```bash
curl -fsSL https://herdr.dev/install.sh | sh
herdr integration install claude
```

- The binary goes to `~/.local/bin/herdr`.
- `bin/setup.sh` links `herdr/config.toml` to `~/.config/herdr/config.toml`.
  Only the file is linked, since herdr writes sockets, logs and sessions to
  `~/.config/herdr`.
- The integration writes `~/.claude/hooks/herdr-agent-state.sh`. Run it on
  each machine, since the script is not in the repo. The `SessionStart` hook
  in `ai/claude/settings.json` skips silently when the script is missing.

## Layout

```mermaid
flowchart TD
    herdr[herdr<br/>prefix C-b] --> work[workspace: work]
    herdr --> repo[workspace: repo]
    herdr --> other[workspace: ...]
    work --> tmuxpane[pane: tmux new-session -A -s main<br/>prefix C-a]
    tmuxpane --> s1[session: app A]
    tmuxpane --> s2[session: app B]
    repo --> tmuxapp[pane: tmux attach -t app]
    repo --> agent1[pane: claude]
    repo --> agent2[pane: claude]
```

- Panes inside herdr get `HERDR_ENV=1` and start plain zsh.
- Tools that create tmux sessions (tmuxinator) work as usual inside a herdr
  pane. With `$TMUX` unset they attach in that pane; inside tmux they switch
  client.
- Run agents in herdr panes, not inside tmux. herdr detects agents by the
  pane foreground process, so an agent inside tmux shows as unknown.
- An agent that starts a tmux session should not attach to it, or it takes
  over the agent pane.

## Agent states

```mermaid
stateDiagram-v2
    [*] --> idle: claude started
    idle --> working: prompt
    working --> blocked: needs permission or input
    blocked --> working: answered
    working --> done: turn finished
    done --> working: next prompt
```

The sidebar sorts agents by attention (`agent_panel_sort = "priority"`), so
`blocked` comes first. `C-b o` jumps to the agent behind the last
notification.

## Driving agents from the CLI

The CLI talks to the running server through a socket. A script can start,
prompt, wait on and read agents:

```bash
herdr agent list
herdr agent start <name> --kind claude --pane <pane_id>
herdr agent prompt <name> "text" --wait
herdr agent wait <name> --until done
herdr agent read <name> --lines 20
herdr notification show "title" --body "text"
```

A loop that prompts an agent every minute:

```bash
while true; do
  herdr agent prompt <name> "check the build and report in one line" --wait
  sleep 60
done
```

Keys: see [Keys](keys.md#herdr).

## Commands

```bash
herdr                       # attach or start
herdr server reload-config  # apply config.toml
herdr server stop           # stop all panes
herdr update                # update binary
```

---

[Back to README](../README.md)
