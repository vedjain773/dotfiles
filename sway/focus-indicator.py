#!/usr/bin/env python3
import fcntl
import json
import subprocess
import sys

MARKER = "\u25cf"  # ●  use \u25a0 for ■


def swaymsg(command):
    subprocess.run(
        ["swaymsg", command],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )


def set_title(con_id, focused):
    fmt = f"{MARKER} %title" if focused else "%title"
    swaymsg(f'[con_id={con_id}] title_format "{fmt}"')


def find_focused(node):
    if node.get("focused"):
        return node
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        found = find_focused(child)
        if found:
            return found
    return None


def main():
    lock = open("/tmp/sway-focus-indicator.lock", "w")
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except OSError:
        return

    try:
        tree = json.loads(
            subprocess.run(
                ["swaymsg", "-t", "get_tree"],
                capture_output=True,
                text=True,
            ).stdout
        )
        focused = find_focused(tree)
        prev = focused["id"] if focused else None
        if prev is not None:
            set_title(prev, True)
    except (json.JSONDecodeError, KeyError):
        prev = None

    proc = subprocess.Popen(
        ["swaymsg", "-t", "subscribe", "-m", '["window"]'],
        stdout=subprocess.PIPE,
        text=True,
    )

    for line in proc.stdout:
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            continue
        if event.get("change") != "focus":
            continue
        con_id = (event.get("container") or {}).get("id")
        if con_id is None:
            continue
        if prev is not None and prev != con_id:
            set_title(prev, False)
        set_title(con_id, True)
        prev = con_id


if __name__ == "__main__":
    main()
