#!/usr/bin/env python3
import pathlib
import subprocess
import time
import os

def run(args):
    try:
        return subprocess.check_output(args, text=True).strip()
    except Exception:
        return "Unavailable"

mem = {}
for line in pathlib.Path("/proc/meminfo").read_text().splitlines():
    key, value = line.split(":", 1)
    mem[key] = int(value.split()[0])

total = mem["MemTotal"] / 1048576
used = (mem["MemTotal"] - mem["MemAvailable"]) / 1048576

def cpu():
    v = list(map(int, pathlib.Path("/proc/stat").read_text().splitlines()[0].split()[1:9]))
    return sum(v), v[3] + v[4]

a, b = cpu()
time.sleep(0.25)
c, d = cpu()
usage = round(100 * (1 - (d-b)/max(c-a,1)))

gpu = run(["nvidia-smi", "--query-gpu=utilization.gpu", "--format=csv,noheader,nounits"])
if gpu.isdigit():
    gpu += "%"

fans = {'CPU Fan': "Unavailable", 'GPU Fan': "Unavailable"}

for hw in pathlib.Path("/sys/class/hwmon").glob("hwmon*"):
    for label in hw.glob("fan*_label"):
        try:
            name = label.read_text().strip()
        except OSError:
            continue
        inp = label.with_name(label.name.replace("_label", "_input"))
        if name in fans and inp.exists():
            try:
                fans[name] = inp.read_text().strip() + " RPM"
            except OSError:
                continue


cpu_temp = "Unavailable"

for hw in pathlib.Path("/sys/class/hwmon").glob("hwmon*"):
    try:
        if (hw / "name").read_text().strip() == "coretemp":
            for label in hw.glob("temp*_label"):
                if label.read_text().strip().startswith("Package"):
                    inp = label.with_name(label.name.replace("_label", "_input"))
                    cpu_temp = f"{int(inp.read_text()) / 1000:.0f}°C"
                    break
    except (OSError, ValueError):
        continue

gpu_temp = run(["nvidia-smi", "--query-gpu=temperature.gpu", "--format=csv,noheader,nounits"])
if gpu_temp.isdigit():
    gpu_temp += "°C"

lines = [
    f"󰔏  CPU Temp  {cpu_temp}",
    f"󰔏  GPU Temp  {gpu_temp}",

    f"󰍛  RAM       {used:.1f} / {total:.2f} GB",
    f"󰻠  CPU       {usage}%",
    f"󰢮  GPU       {gpu}",
    f"󰈐  CPU Fan   {fans['CPU Fan']}",
    f"󰈐  GPU Fan   {fans['GPU Fan']}",
    "󰆍  Open System Monitor"
]

result = subprocess.run(
    ["rofi", "-dmenu", "-i", "-p", "System Status"],
    input="\n".join(lines),
    text=True,
    stdout=subprocess.PIPE
)

if "Open System Monitor" in result.stdout:
    os.execlp("alacritty", "alacritty", "-e", "btop")
