#!/bin/sh

#--- Dev Session ---
tmux new-session -d -s "dev" -n "nvim" -c "/Users/rickbordelon/.config/nvim"
tmux new-window -t "dev:1" -n "dotfiles" -c "/Users/rickbordelon/Documents/Projects/dotfiles"

#--- RxLocal Session ---
tmux new-session -d -s "rxlocal" -n "agents" -c "/Users/rickbordelon/Documents/Projects/rxlocal-workspace"
tmux new-window -t "rxlocal:1" -n "work" -c "/Users/rickbordelon/Documents/Projects/rxlocal-workspace"
tmux new-window -t "rxlocal:2" -n "run" -c "/Users/rickbordelon/Documents/Projects/rxlocal-workspace/src/RxLocal"

#--- ARM Session ---
tmux new-session -d -s "arm" -n "arm" -c "/Users/rickbordelon/Documents/Projects/arm"
tmux send-keys "nvim move.sh" Enter;
tmux split-window -c "#{pane_current_path}";
tmux split-window -h -c "#{pane_current_path}";
tmux select-pane -U
tmux split-window -h -c "#{pane_current_path}";
