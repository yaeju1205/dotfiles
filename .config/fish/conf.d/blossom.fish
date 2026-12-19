# blossom — a soft, low-chroma dark theme for fish
# Palette: https://github.com/yaeju1205/blossom.vim (colors/blossom.vim)
# Roles follow the vim highlight groups (Comment, String, Operator, ...).

status is-interactive; or exit

set -l bg0 070707 # background
set -l bg1 252425 # raised surface
set -l bg2 2D2B2D # hover / cursorline
set -l bg3 5E585E # muted / comment
set -l vs0 3D393D # visual selection
set -l fg0 C7B7BA # primary text
set -l fg1 A6989B # secondary text
set -l fg8 95888B # faint text / delimiters
set -l fg9 96869A # function
set -l sa0 B28D9E # signature pink
set -l sa1 9F7082 # deep rose
set -l sa2 7F5E6A # operator
set -l sr0 AB7DAB # blossom magenta
set -l sr1 936793
set -l pi0 887A87 # keyword / hint
set -l gp1 8F8190 # constant
set -l er0 A56661 # error
set -l yl0 957F5F # warn
set -l gr0 6C8778 # ok
set -l gb0 7B76A5 # info / string

# --- Syntax highlighting ---
set -g fish_color_normal $fg0
set -g fish_color_command $sa0
set -g fish_color_keyword $pi0
set -g fish_color_param $fg1
set -g fish_color_option $fg9
set -g fish_color_quote $gb0
set -g fish_color_redirection $sa1
set -g fish_color_end $sa2
set -g fish_color_operator $sa2
set -g fish_color_escape $gp1
set -g fish_color_comment $bg3
set -g fish_color_error $er0
set -g fish_color_autosuggestion $bg3
set -g fish_color_valid_path --underline
set -g fish_color_cancel $er0 --reverse
set -g fish_color_selection $fg0 --background=$vs0
set -g fish_color_search_match --background=$vs0
set -g fish_color_history_current $sa0 --bold

# --- Prompt ---
set -g fish_color_cwd $sa0
set -g fish_color_cwd_root $er0
set -g fish_color_user $fg9
set -g fish_color_host $fg1
set -g fish_color_host_remote $yl0
set -g fish_color_status $er0

# --- Completion pager ---
set -g fish_pager_color_progress $bg0 --background=$pi0
set -g fish_pager_color_prefix $sa0 --bold
set -g fish_pager_color_completion $fg1
set -g fish_pager_color_description $bg3
set -g fish_pager_color_background
set -g fish_pager_color_selected_background --background=$bg2
set -g fish_pager_color_selected_prefix $sr0 --bold
set -g fish_pager_color_selected_completion $fg0
set -g fish_pager_color_selected_description $fg8
set -g fish_pager_color_secondary_background
set -g fish_pager_color_secondary_prefix $sa0 --bold
set -g fish_pager_color_secondary_completion $fg1
set -g fish_pager_color_secondary_description $bg3

# --- Git prompt (fish_git_prompt / fish_vcs_prompt) ---
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_color $pi0
set -g __fish_git_prompt_color_branch $sr0
set -g __fish_git_prompt_color_branch_detached $yl0
set -g __fish_git_prompt_color_dirtystate $yl0
set -g __fish_git_prompt_color_stagedstate $gr0
set -g __fish_git_prompt_color_untrackedfiles $fg8
set -g __fish_git_prompt_color_invalidstate $er0
set -g __fish_git_prompt_color_upstream $gb0
set -g __fish_git_prompt_color_cleanstate $gr0
