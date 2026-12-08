#!/bin/bash
# PreToolUse guard for Gmail label calls: allow label / unlabel only with the five Agent/*
# triage labels. Anything else (TRASH, SPAM, INBOX, the user's Todo label, other user labels,
# or a missing label list) is blocked. See context/tools/mail-triage.md.
#
# Used in two places: the mail-triage subagent's frontmatter, and the project-wide hook in
# .claude/settings.json. Extra label IDs given as arguments are allowed too.
#
# Setup: replace the LABEL_ID_* placeholders below with your Gmail label IDs (see README).
# Until then every label call is blocked, which is the safe default.
ALLOWED="LABEL_ID_TASK LABEL_ID_ACTION LABEL_ID_INFO LABEL_ID_FYI LABEL_ID_SKIP $*"

input=$(cat)
ids=$(printf '%s' "$input" | jq -r '(.tool_input.labelIds // .tool_input.label_ids // empty) | .[]' 2>/dev/null)
if [ -z "$ids" ]; then
  echo "gmail-label-guard: no label IDs found in the call; blocked." >&2
  exit 2
fi
for id in $ids; do
  case " $ALLOWED " in
    *" $id "*) ;;
    *) echo "gmail-label-guard: label '$id' is not a triage label; only Agent/* labels are allowed." >&2
       exit 2 ;;
  esac
done
exit 0
