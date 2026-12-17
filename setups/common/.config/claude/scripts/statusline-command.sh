#!/usr/bin/env bash
input=$(cat)
 
# Claude metadata
 
cwd=$(jq -r '.workspace.current_dir // .cwd // "."' <<< "$input")
project=$(jq -r '.workspace.project_dir // .workspace.current_dir // "."' <<< "$input")
 
model=$(jq -r '.model.display_name // empty' <<< "$input")
effort=$(jq -r '.effort.level // empty' <<< "$input")
 
used=$(jq -r '.context_window.used_percentage // empty' <<< "$input")
 
worktree=$(jq -r '.worktree.name // .workspace.git_worktree // empty' <<< "$input")
 
five_hour=$(jq -r '.rate_limits.five_hour.used_percentage // empty' <<< "$input")
five_reset=$(jq -r '.rate_limits.five_hour.resets_at // empty' <<< "$input")
 
seven_day=$(jq -r '.rate_limits.seven_day.used_percentage // empty' <<< "$input")
seven_reset=$(jq -r '.rate_limits.seven_day.resets_at // empty' <<< "$input")
 
# Colors
 
sep=$'\ue0b0'
prev=""
 
rgb() {
    local h=${1#\#}
    printf '%d;%d;%d' \
        "0x${h:0:2}" \
        "0x${h:2:2}" \
        "0x${h:4:2}"
}
 
seg() {
    local bg=$1 fg=$2 text=$3
 
    if [[ -n "$prev" ]]; then
        printf '\033[38;2;%sm\033[48;2;%sm%s' \
            "$(rgb "$prev")" "$(rgb "$bg")" "$sep"
    fi
 
    printf '\033[38;2;%sm\033[48;2;%sm%s' \
        "$(rgb "$fg")" "$(rgb "$bg")" "$text"
 
    prev=$bg
}
 
# Usage formatting
 
usage_info() {
    local label=$1 pct=$2 reset=$3
 
    [[ "$pct" =~ ^[0-9]+([.][0-9]+)?$ ]] || return
 
    local value
    value=$(printf '%.0f' "$pct")
 
    local reset_info=""
    if [[ "$reset" =~ ^[0-9]+$ ]]; then
        reset_info=" ↻ $(date -d "@$reset" '+%H:%M')"
    fi
 
    printf '%s %s%%%s' "$label" "$value" "$reset_info"
}
 
usage_color() {
    local pct=$1
 
    if (( $(awk "BEGIN {print ($pct >= 80)}") )); then
        printf '#bf616a'
    elif (( $(awk "BEGIN {print ($pct >= 60)}") )); then
        printf '#ebcb8b'
    else
        printf '#a3be8c'
    fi
}
 
# Project
 
dir=$(basename "$project")
 
# Git
 
branch=""
git_info=""
 
if git -C "$cwd" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
 
    branch=$(git --no-optional-locks -C "$cwd" \
        symbolic-ref --short HEAD 2>/dev/null)
 
    if [[ -z "$branch" ]]; then
        branch=$(git --no-optional-locks -C "$cwd" \
            rev-parse --short HEAD 2>/dev/null)
    fi
 
    status=$(git --no-optional-locks -C "$cwd" \
        status --porcelain=v1 --untracked-files=normal 2>/dev/null)
 
    read -r staged modified untracked <<< "$(
        awk '
            /^\?\?/ {
                untracked++
                next
            }
            {
                x = substr($0, 1, 1)
                y = substr($0, 2, 1)
 
                if (x != " ") staged++
                if (y != " ") modified++
            }
            END {
                printf "%d %d %d\n", staged, modified, untracked
            }
        ' <<< "$status"
    )"
 
    git_info=$branch
 
    (( staged > 0 )) && git_info+=" +$staged"
    (( modified > 0 )) && git_info+=" ~$modified"
    (( untracked > 0 )) && git_info+=" ?$untracked"
fi
 
# Context
 
ctx=""
ctx_bg="#a3be8c"
 
if [[ "$used" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
 
    pct=$(printf '%.0f' "$used")
 
    filled=$(( (pct + 5) / 10 ))
    (( filled > 10 )) && filled=10
 
    bar=$(printf '%*s' "$filled" '')
    bar=${bar// /█}
 
    empty=$(printf '%*s' "$((10 - filled))" '')
    empty=${empty// /░}
 
    ctx="$bar$empty ${pct}%"
    ctx_bg=$(usage_color "$pct")
fi
 
# Rate limits
 
five_info=$(usage_info "5h" "$five_hour" "$five_reset")
seven_info=$(usage_info "7d" "$seven_day" "$seven_reset")
 
# Render
 
# User
seg "#2e3440" "#d8dee9" " $(whoami) "
 
# Host
seg "#5e81ac" "#2e3440" "@$(hostname -s)"
 
# Project
seg "#81a1c1" "#2e3440" " 󰉋 $dir "
 
# Worktree
if [[ -n "$worktree" ]]; then
    seg "#b48ead" "#2e3440" " 󰏖 $worktree "
fi
 
# Git
if [[ -n "$branch" ]]; then
    seg "#88c0d0" "#2e3440" " 󰘬 $git_info "
fi
 
# Model and effort
if [[ -n "$model" ]]; then
    model_info="$model"
    [[ -n "$effort" ]] && model_info+=" · $effort"
 
    seg "#8fbcbb" "#2e3440" " $model_info "
fi
 
# 5-hour usage
if [[ -n "$five_info" ]]; then
    seg "$(usage_color "$five_hour")" "#2e3440" " $five_info "
fi
 
# 7-day usage
if [[ -n "$seven_info" ]]; then
    seg "$(usage_color "$seven_day")" "#2e3440" " $seven_info "
fi
 
# Context
if [[ -n "$ctx" ]]; then
    seg "$ctx_bg" "#2e3440" " $ctx "
fi
 
# Time
seg "#5e81ac" "#2e3440" " $(date +%H:%M) "
 
# Final separator and reset
printf '\033[38;2;%sm\033[49m%s\033[0m' \
    "$(rgb "$prev")" "$sep"
