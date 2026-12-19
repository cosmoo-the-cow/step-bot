"""Launcher: loads .env, then runs main.py."""
import os
import pathlib
import runpy

env_file = pathlib.Path(__file__).with_name(".env")
if env_file.exists():
    for line in env_file.read_text(encoding="utf-8-sig").splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            key, value = line.split("=", 1)
            os.environ.setdefault(key.strip(), value.strip().strip('"').strip("'"))

runpy.run_path(str(pathlib.Path(__file__).with_name("main.py")), run_name="__main__")
