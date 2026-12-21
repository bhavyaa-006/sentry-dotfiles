function fastfetch
    printf "\033[H\033[2J"
    command fastfetch --config "$HOME/.config/fastfetch/config.jsonc" $argv
end
