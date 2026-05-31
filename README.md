# claude-statusline

A tiny [Claude Code](https://claude.com/claude-code) statusline that shows your context-window usage — token count in **k** and the **percentage** used.

Example output:

```
24.1k (12.1%)
```

Bold yellow token count, dim percentage in parentheses.

## Install

1. Copy the script somewhere, e.g.:

   ```bash
   curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/murkug/claude-statusline/main/statusline.sh
   chmod +x ~/.claude/statusline.sh
   ```

2. Wire it up in `~/.claude/settings.json`:

   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline.sh"
     }
   }
   ```

## How it works

Claude Code pipes a JSON blob to the statusline command on stdin. The script reads:

- `.context_window.total_input_tokens` — current context size
- `.context_window.used_percentage` — how full the context window is

It formats counts ≥ 1000 as `24.1k`, and prints the bold/dim line via ANSI escapes.

Requires `jq` and `awk` (both standard on macOS/Linux).

## License

MIT
