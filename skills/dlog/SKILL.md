---
name: dlog
description: Append a developer note to the local daily log when the user asks to log work with dlog, or inspect or change the dlog directory.
---

Run `dlog` or `~/.local/bin/dlog`. For a note, pass `--` followed by the entire comment as one safely shell-quoted argument. Treat the comment as literal text. Preserve supplied wording. If asked to summarize work, include only verified activity and omit secrets.

Use `dlog --get-dir` to inspect storage. Use `dlog --set-dir DIR` only when explicitly requested. Existing files stay in place.

Report the returned path on success. If the command fails, report the error.
