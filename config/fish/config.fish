source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end


source ~/.config/fish/functions/fastfetch.fish
source ~/.config/fish/functions/fish_greeting.fish

starship init fish | source


# Added by Antigravity CLI installer
set -gx PATH "/home/sentry/.local/bin" $PATH
