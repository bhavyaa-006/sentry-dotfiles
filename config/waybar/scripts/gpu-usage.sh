#!/usr/bin/env bash
usage=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null | head -n1)
echo "${usage:-N/A}%"
