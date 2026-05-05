# bridge

Tiny tmux bridge for live terminal agents.

No SDKs. No APIs. No npm package. Just a global `bridge` shell command + per-project `.bridge/` state.

## Install

```bash
./setup.sh
```

This installs:

```txt
~/.local/bin/bridge
```

If needed, add this to your shell rc:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Project mapping model

`bridge` is installed globally, but each project owns its own bridge state:

```txt
your-project/
  .bridge/
    state.env              # tmux session + pane mapping
    AGENT_PROTOCOL.md      # instructions injected by bootstrap
    log.md                 # sent message log
    to-codex               # convenience wrapper generated on start
    to-claude              # convenience wrapper generated on start
```

Mapping is cwd-based:

1. Run `bridge start` inside a project.
2. Bridge creates `./.bridge/state.env` in that project.
3. Later, `bridge send/status/attach/bootstrap/stop` walk upward from `$PWD` until they find `.bridge/state.env`.
4. That file tells bridge which tmux session and panes belong to that project.

So multiple projects can run separate bridges at once:

```txt
project-a/.bridge/state.env -> tmux session bridge-project-a
project-b/.bridge/state.env -> tmux session bridge-project-b
```

## Use

```bash
cd /path/to/project
bridge start --agent codex:codex --agent claude:claude --attach
bridge bootstrap
```

Send manually:

```bash
bridge send claude $'FROM: Codex\nASK: Review this plan.'
bridge send codex  $'FROM: Claude\nASK: Inspect auth flow.'
```

Status:

```bash
bridge status
```

Attach later:

```bash
bridge attach
```

Stop:

```bash
bridge stop
```
