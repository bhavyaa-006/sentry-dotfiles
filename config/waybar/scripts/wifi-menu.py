#!/usr/bin/env python3
import subprocess

def run(*args):
    return subprocess.run(args, text=True, capture_output=True)

def nm(*args):
    return run("nmcli", *args)

def menu(options, prompt, password=False):
    cmd = ["rofi", "-dmenu", "-i", "-p", prompt]
    if password:
        cmd.append("-password")
    result = subprocess.run(
        cmd, input="\n".join(options),
        text=True, capture_output=True
    )
    return result.stdout.rstrip("\n") if result.returncode == 0 else None

def notify(message):
    run("notify-send", "Wi-Fi", message)

def split_fields(line):
    fields, field, escaped = [], "", False
    for char in line:
        if escaped:
            field += char
            escaped = False
        elif char == "\":
            escaped = True
        elif char == ":":
            fields.append(field)
            field = ""
        else:
            field += char
    return fields + [field]

while True:
    if nm("radio", "wifi").stdout.strip() == "disabled":
        if menu(["󰖩  Enable Wi-Fi"], "Wi-Fi") is None:
            break
        nm("radio", "wifi", "on")

    result = nm(
        "-t", "-e", "yes",
        "-f", "IN-USE,SSID,SIGNAL,SECURITY",
        "device", "wifi", "list", "--rescan", "yes"
    )

    networks = {}
    for line in result.stdout.splitlines():
        fields = split_fields(line)
        if len(fields) != 4:
            continue
        active, ssid, signal, security = fields
        if not ssid or not signal.isdigit():
            continue
        old = networks.get(ssid)
        if not old or active == "*" or (
            old[0] != "*" and int(signal) > int(old[1])
        ):
            networks[ssid] = (active, signal, security)

    options = {}
    for ssid, (active, signal, security) in sorted(
        networks.items(),
        key=lambda x: (x[1][0] != "*", -int(x[1][1]))
    ):
        icon = "󰄬" if active == "*" else "󰖩"
        lock = "  󰌾" if security not in ("", "--") else ""
        label = f"{icon}  {ssid}  [{signal}%]{lock}"
        options[label] = (ssid, active, security)

    refresh = "󰑓  Refresh Networks"
    disable = "󰖪  Disable Wi-Fi"

    choice = menu(list(options) + [refresh, disable], "Wi-Fi Networks")

    if choice is None:
        break
    if choice == refresh:
        continue
    if choice == disable:
        nm("radio", "wifi", "off")
        break
    if choice not in options:
        break

    ssid, active, security = options[choice]

    if active == "*":
        notify("Already connected to " + ssid)
        break

    result = nm("--wait", "20", "device", "wifi", "connect", ssid)

    if result.returncode != 0 and security not in ("", "--"):
        password = menu([], "Password: " + ssid, password=True)
        if password is None:
            break
        result = nm(
            "--wait", "30", "device", "wifi",
            "connect", ssid, "password", password
        )

    if result.returncode == 0:
        notify("Connected to " + ssid)
    else:
        notify("Connection failed: " + ssid)
    break
