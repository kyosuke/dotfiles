#!/bin/sh
input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "Unknown Model"' | sed 's/^Claude //;s/ context//')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // ""')
dirname=""
branch_part=""

if [ -n "$cwd" ]; then
  dirname=$(basename "$cwd")
  branch=$(git -C "$cwd" --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null)
  [ -n "$branch" ] && branch_part="󰘬 ${branch}  "
fi

# Helper: make_bar <percentage_int> <width>
make_bar() {
  pct=$1; width=$2
  filled=$(( pct * width / 100 ))
  empty=$(( width - filled ))
  bar=""; i=0
  while [ $i -lt $filled ]; do bar="${bar}█"; i=$(( i + 1 )); done
  i=0
  while [ $i -lt $empty ]; do bar="${bar}░"; i=$(( i + 1 )); done
  printf "%s" "$bar"
}

# Context bar (5 chars): クリア目安は50%
#   0-50%: white fills at 10% per char (full at 50%)
#   60%-:  red chars replace from left at 10% per char (all red at 100%)
make_ctx_bar() {
  pct=$1
  filled=$(( pct / 10 )); [ "$filled" -gt 5 ] && filled=5
  red=$(( pct / 10 - 5 )); [ "$red" -lt 0 ] && red=0; [ "$red" -gt 5 ] && red=5
  white=$(( filled - red ))
  bar=""; i=0
  while [ $i -lt "$red" ]; do bar="${bar}█"; i=$(( i + 1 )); done
  [ "$red" -gt 0 ] && bar="\033[31m${bar}\033[0m"
  i=0
  while [ $i -lt "$white" ]; do bar="${bar}█"; i=$(( i + 1 )); done
  i=$filled
  while [ $i -lt 5 ]; do bar="${bar}░"; i=$(( i + 1 )); done
  if [ "$red" -gt 0 ]; then
    printf "%b \033[31m%d%%\033[0m" "$bar" "$pct"
  else
    printf "%s %d%%" "$bar" "$pct"
  fi
}

# Format reset time from Unix timestamp: <HH:MM> today, <M/D HH:MM> future days
format_reset_time() {
  epoch=$1
  [ -z "$epoch" ] && return
  today=$(date "+%Y-%m-%d")
  reset_day=$(date -r "$epoch" "+%Y-%m-%d")
  reset_time=$(date -r "$epoch" "+%H:%M")
  if [ "$reset_day" = "$today" ]; then
    printf " <%s>" "$reset_time"
  else
    m=$((10#$(date -r "$epoch" "+%m")))
    d=$((10#$(date -r "$epoch" "+%d")))
    printf " <%d/%d %s>" "$m" "$d" "$reset_time"
  fi
}

if [ -n "$used" ]; then
  used_int=$(printf "%.0f" "$used")
  ctx_part="󰧑 $(make_ctx_bar "$used_int")"
else
  ctx_part="󰧑 ░░░░░ -%"
fi

five=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
five_resets=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
week=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
week_resets=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')
rate_part=""
if [ -n "$five" ]; then
  five_int=$(printf "%.0f" "$five")
  reset_str=""
  [ "$five_int" -ge 25 ] && reset_str=$(format_reset_time "$five_resets")
  rate_part="  󱑍 $(make_bar "$five_int" 4) ${five_int}%${reset_str}"
fi
if [ -n "$week" ]; then
  week_int=$(printf "%.0f" "$week")
  reset_str=""
  [ "$week_int" -ge 25 ] && reset_str=$(format_reset_time "$week_resets")
  rate_part="${rate_part}  󰃭 $(make_bar "$week_int" 4) ${week_int}%${reset_str}"
fi

printf "󰉋 %s  %s󰚩 %s  %s%s" "$dirname" "$branch_part" "$model" "$ctx_part" "$rate_part"
