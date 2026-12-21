#!/usr/bin/env python3
import json
import subprocess

def pactl(*args):
    return subprocess.check_output(["pactl", *args], text=True).strip()

sinks = json.loads(pactl("-f", "json", "list", "sinks"))
default = pactl("get-default-sink")

if not sinks:
    exit()

options = []
for sink in sinks:
    icon = "󰄬" if sink["name"] == default else "󰕾"
    options.append(icon + "  " + sink["description"])

result = subprocess.run(
    ["rofi", "-dmenu", "-i", "-p", "Audio Output", "-format", "i"],
    input="\n".join(options),
    text=True,
    capture_output=True
)

if result.returncode != 0:
    exit()

index = int(result.stdout.strip())
if not 0 <= index < len(sinks):
    exit()

target = sinks[index]["name"]
pactl("set-default-sink", target)

for stream in json.loads(pactl("-f", "json", "list", "sink-inputs")):
    subprocess.run(
        ["pactl", "move-sink-input", str(stream["index"]), target],
        capture_output=True
    )
