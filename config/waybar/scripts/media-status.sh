#!/usr/bin/env bash
case "$(playerctl status 2>/dev/null)" in
    Playing) echo "󰏤" ;;
    Paused) echo "󰐊" ;;
    *) echo "󰐊" ;;
esac
