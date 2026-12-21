#!/usr/bin/env bash
case "$1" in
    toggle)
        if systemctl --user is-active --quiet waybar-caffeine.service; then
            systemctl --user stop waybar-caffeine.service
        else
            systemd-run --user --unit=waybar-caffeine --collect systemd-inhibit --what=idle:sleep --mode=block --who=Caffeine --why="Keep laptop awake" sleep infinity
        fi
        ;;
    *)
        if systemctl --user is-active --quiet waybar-caffeine.service; then
            echo "{\"text\":\"󰅶\",\"tooltip\":\"Caffeine ON - Sleep inhibited\"}"
        else
            echo "{\"text\":\"󰾫\",\"tooltip\":\"Caffeine OFF\"}"
        fi
        ;;
esac
