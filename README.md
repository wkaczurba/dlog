# dlog

Record a developer note from Bash. Each entry gets a local timestamp and goes into today's Markdown file.

```bash
dlog Fixed login timeout
dlog 'Reviewed PR #42 and updated the docs'
```

## Install

Requires Python 3.6+, Bash and GNU install. No Python packages are needed.

Run `./install` or `./install.sh` from the repository root. It installs or updates these files for your user account.

| Component | Location |
| --- | --- |
| Bash command | `~/.local/bin/dlog` |
| Codex skill | `$CODEX_HOME/skills/dlog/SKILL.md` (defaults to `~/.codex/skills/dlog/SKILL.md`) |
| Claude Code skill | `~/.claude/skills/dlog/SKILL.md` |

If Bash cannot find `dlog`, add `export PATH="$HOME/.local/bin:$PATH"` to `~/.bashrc` and open a new terminal. To try the CLI without installing, run `./dlog --help`.

## Usage

```bash
dlog --help
dlog --show
dlog --show-all
dlog --get-dir
dlog --set-dir "$HOME/Developer Notes"
dlog -- '--verbose now shows the request ID'
dlog --set-dir ~/.dlog
```

Use single quotes for shell characters like `$` and `&`. Put `--` before a note that starts with a dash.

By default, dlog appends to `~/.dlog/YYYY-MM-DD.md` and prints the file path. For example, a day's file might contain

```markdown
- 09:15:32 Fixed login timeout
- 11:42:10 Reviewed PR #42 and updated the docs
```

Use `--show` for yesterday and today in local time or `--show-all` for every daily log in the configured directory. Both print entries oldest first under date headings and skip missing days.

Read today's entries with `cat "$(dlog --get-dir)/$(date +%F).md"`.

Changing the directory creates it if needed and saves its absolute path in `~/.config/dlog/directory`. Existing logs stay where they are.

## Codex and Claude Code

Start a new session after installation. Try `$dlog Summarize and log today's changes` in Codex or `/dlog Fixed login timeout` in Claude Code. Both skills use the same command and log directory as Bash.
