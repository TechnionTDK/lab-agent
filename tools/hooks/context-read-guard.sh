#!/bin/bash
# PreToolUse guard for the mail-context subagent: Read, Grep and Glob may only touch
# context/ and tasks.md in the project (never .env, tools/, transcripts, home). A Grep or
# Glob without an explicit path is blocked, since it would default to the whole project.
# See context/tools/mail-triage.md.
# A Glob pattern (or a Grep glob filter) that is absolute, starts with ~ or contains .. is
# blocked too, since it could reach outside the path it is given.
root=$(realpath "$CLAUDE_PROJECT_DIR")

input=$(cat)
tool=$(printf '%s' "$input" | jq -r '.tool_name // empty' 2>/dev/null)
case "$tool" in
  Glob) g=$(printf '%s' "$input" | jq -r '.tool_input.pattern // empty' 2>/dev/null) ;;
  Grep) g=$(printf '%s' "$input" | jq -r '.tool_input.glob // empty' 2>/dev/null) ;;
  *) g="" ;;
esac
case "$g" in
  /* | ~* | *..*)
    echo "context-read-guard: pattern '$g' may reach outside context/; use a relative pattern without '..'; blocked." >&2
    exit 2 ;;
esac
p=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null)
if [ -z "$p" ]; then
  echo "context-read-guard: give an explicit path under context/ or tasks.md; blocked." >&2
  exit 2
fi
case "$p" in /*) ;; *) p="$root/$p" ;; esac
real=$(realpath "$p" 2>/dev/null)
if [ -z "$real" ]; then
  echo "context-read-guard: path '$p' does not exist; blocked." >&2
  exit 2
fi
case "$real" in
  "$root/context" | "$root/context/"* | "$root/tasks.md") exit 0 ;;
esac
echo "context-read-guard: '$p' is outside context/ and tasks.md; blocked." >&2
exit 2
