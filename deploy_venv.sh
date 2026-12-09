#!/bin/bash
set -e
D="$HOME/flask_deploy"
"$D/prep_venv.sh"
pkill -f "flask_app" 2>/dev/null || true
rm -rf "$D/repo"
git clone "https://github.com/TurhanCel/flask-automated-deployment.git" "$D/repo"
sed -i 's/port=5555/port=5050/g' "$D/repo/flask_app/flask_app.py"
cd "$D/repo/flask_app" && nohup "$D/.venv_flask/bin/python" -u flask_app.py > "$D/logs/flask_app.log" 2>&1 &
cd "$D/repo/flask_app_login" && nohup "$D/.venv_flask/bin/python" -u flask_app_login.py > "$D/logs/flask_app_login.log" 2>&1 &
sleep 2 && echo "Deployment voltooid!"
