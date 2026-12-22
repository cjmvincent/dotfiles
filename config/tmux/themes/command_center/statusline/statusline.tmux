set -g @red         "#e96c75"
set -g @lightred    "#e06c75"
set -g @green       "#23d18b"
set -g @lightgreen  "#6bca78"
set -g @yellow      "#feff6e"
set -g @lightyellow "#feff6e"
set -g @blue        "#3b8eea"
set -g @lightblue   "#61afef"
set -g @pink        "#d670d6"
set -g @lightpink   "#d670d6"
set -g @white       "#f8f8f2"
set -g @black       "#282a36"
set -g @lightgray   "#666666"
set -g @gray        "#161618"
set -g @backg       "#161618"
set -g @accent      "blue"

# The baseplate the bricks sit on (-F copies @blue's value now)
set -gF @baseplate "#{@blue}"

# Brick colors cycle by window index: yellow, red, green, pink
# (blue is left out so no brick blends into the baseplate)
set -g @tabcolor "#{?#{==:#{e|m|:#{window_index},4},0},#{@yellow},#{?#{==:#{e|m|:#{window_index},4},1},#{@red},#{?#{==:#{e|m|:#{window_index},4},2},#{@green},#{@pink}}}}"

set -g mode-style "fg=#{@black},bg=#{@yellow}"

set -g message-style "fg=#{@yellow},bg=#{@black},bold"
set -g message-command-style "fg=#{@yellow},bg=#{@black},bold"

set -g pane-border-style "fg=#{@black}"
set -g pane-active-border-style "fg=#{@yellow}"

source-file $HOME/.config/tmux/themes/command_center/statusline/hostname.tmux
source-file $HOME/.config/tmux/themes/command_center/statusline/mode_indicator.tmux
#source-file $HOME/.config/tmux/themes/command_center/statusline/speedtest.tmux

# Mode indicator bricks (set after the module so these win)
set -g @mode_indicator_empty_mode_style  "fg=#{@black},bg=#{@green},bold"
set -g @mode_indicator_prefix_mode_style "fg=#{@black},bg=#{@pink},bold"
set -g @mode_indicator_copy_mode_style   "fg=#{@black},bg=#{@yellow},bold"
set -g @mode_indicator_sync_mode_style   "fg=#{@black},bg=#{@red},bold"

set -g status "on"
set -g status-justify "right"
set -g status-style "fg=#{@black},bg=#{@baseplate}"

set -g status-left-length "100"
set -g status-right-length "100"
set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#{@black},bg=#{@red},bold] #U@#H#{?#{pane_ssh_port},:#{pane_ssh_port},} #[bg=#{@baseplate},nobold] "

set -g status-right "#{tmux_mode_indicator}"

setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#{@black},bg=#{@baseplate}"
setw -g window-status-activity-style "underscore,fg=#{@black},bg=#{@baseplate}"

setw -g window-status-format "#[fg=#{@black},bg=#{E:@tabcolor},nobold] 󱗼  #W#{?window_flags, #F,} "

setw -g window-status-current-format "#[fg=#{@black},bg=#{E:@tabcolor},bold] 󱓻  #W#{?window_flags, #F,} "

set -g @prefix_highlight_output_prefix "#[fg=#{@black},bg=#{@pink},bold] "
set -g @prefix_highlight_output_suffix " #[bg=#{@baseplate}]"
