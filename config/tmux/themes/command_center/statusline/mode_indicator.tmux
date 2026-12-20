
# Styling tmux-mode-indicator plugin
# prompt to display when tmux prefix key is pressed
#set -g @mode_indicator_prefix_prompt ' WAIT '
set -g @mode_indicator_prefix_prompt '  '

# prompt to display when tmux is in copy mode
#set -g @mode_indicator_copy_prompt ' COPY '
set -g @mode_indicator_copy_prompt ' 󰏫 '

# prompt to display when tmux has synchronized panes
#set -g @mode_indicator_sync_prompt ' SYNC '
set -g @mode_indicator_sync_prompt ' 󰈅 '

# prompt to display when tmux is in normal mode
#set -g @mode_indicator_empty_prompt ' TMUX '
set -g @mode_indicator_empty_prompt '  '

# style values for prefix prompt
#set -g @mode_indicator_prefix_mode_style 'bg=#{@yellow},fg=#{@gray},bold'
set -g @mode_indicator_prefix_mode_style 'bg=#{@default},fg=#{@yellow},bold'

# style values for copy prompt
#set -g @mode_indicator_copy_mode_style 'bg=#{@green},fg=#{@gray}bold'
set -g @mode_indicator_copy_mode_style 'bg=#{@default},fg=#{@green}bold'

# style values for sync prompt
#set -g @mode_indicator_sync_mode_style 'bg=#{@pink},fg=#{@gray},bold'
set -g @mode_indicator_sync_mode_style 'bg=#{@default},fg=#{@pink},bold'

# style values for empty prompt
#set -g @mode_indicator_empty_mode_style 'bg=#{@white},fg=#{@gray},bold'
set -g @mode_indicator_empty_mode_style 'bg=#{@default},fg=#{@white},bold'