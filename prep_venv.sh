#!/bin/bash
set -e
mkdir -p "$HOME/flask_deploy/logs"
sudo apt-get update -y && sudo apt-get install -y git python3 python3-pip python3-venv
[ ! -d "$HOME/flask_deploy/.venv_flask" ] && python3 -m venv "$HOME/flask_deploy/.venv_flask"
"$HOME/flask_deploy/.venv_flask/bin/pip" install --upgrade pip flask pyopenssl
