#!/usr/bin/env bash
set -e

# Keep only the active pane in the current window
tmux kill-pane -a

# Split right (30% width) preserving current working directory
right_pane=$(tmux split-window -h -l 30% -c "#{pane_current_path}" -P -F "#{pane_id}")
left_pane=$(tmux list-panes -F "#{pane_id}" | head -n 1)

# Launch nvim on the left (70%) and agy on the right (30%)
tmux send-keys -t "$left_pane" "nvim" C-m
tmux send-keys -t "$right_pane" "agy" C-m

# Focus nvim pane
tmux select-pane -t "$left_pane"
