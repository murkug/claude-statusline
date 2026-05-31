#!/bin/bash
input=$(cat)

tokens=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
pct=$(echo "$input" | jq -r '.context_window.used_percentage // 0')

# Formatera tokens: t.ex. 24100 -> 24.1k, 950 -> 950
if [ "$tokens" -ge 1000 ]; then
  num=$(awk "BEGIN { printf \"%.1fk\", $tokens/1000 }")
else
  num="$tokens"
fi

pctfmt=$(awk "BEGIN { printf \"%.1f\", $pct }")

# Fet gul siffra + grå procent inom parentes
printf '\033[1;33m%s\033[0m \033[2m(%s%%)\033[0m' "$num" "$pctfmt"
