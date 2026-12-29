# CLAUDE.md

dlog is a small Bash command that appends timestamped developer notes to a daily Markdown file. It ships with one skill shared by Claude Code and Codex. See `README.md` for user documentation.

## Layout

- `dlog`: the whole CLI, a single Python script with no file extension.
- `skills/dlog/SKILL.md`: the skill, installed unchanged for both Claude Code and Codex.
- `install.sh`: copies the CLI and skill into the user's home directory.

## Constraints

- Keep the CLI compatible with Python 3.6 and limited to the standard library.
- Logs are private: keep the `0o077` umask.
- Only append to log files. Changing the directory must not move or modify existing logs.
- On success, print only the resulting path to stdout. The skill reports it to the user.
- Keep `--` working, so notes that start with a dash are stored literally.
- Keep `README.md` and `SKILL.md` in step with changes to CLI options or install paths.

## Testing

There is no test suite. Use a temporary home so that tests never touch the real log or config:

```bash
t=$(mktemp -d)
HOME="$t" ./dlog -- '--test note'
HOME="$t" ./dlog --set-dir "$t/notes"
HOME="$t" ./dlog --get-dir
HOME="$t" CODEX_HOME="$t/.codex" ./install.sh
```

The installed files are copies. Repository edits take effect only after running `./install.sh`, which overwrites the user's installed versions, so ask before running it against the real home directory.
