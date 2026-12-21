#!/usr/bin/env bash

profile=$(powerprofilesctl get 2>/dev/null)

case "$profile" in
    performance) icon="󰓅" ;;
    balanced) icon="󰾅" ;;
    power-saver) icon="󰌪" ;;
    *) icon="?" ;;
esac

printf "{\"text\":\"%s\",\"tooltip\":\"Power profile: %s\",\"class\":\"%s\"}\n" "$icon" "$profile" "$profile"
