#!/bin/bash
set -e
D="$HOME/flask_deploy"
pkill -f "flask_app" 2>/dev/null || true
sudo docker rm -f flask_app_c flask_login_c 2>/dev/null || true
rm -rf "$D/repo"
git clone "https://github.com/TurhanCel/flask-automated-deployment.git" "$D/repo"
sed -i 's/port=5555/port=5050/g' "$D/repo/flask_app/flask_app.py"

cat << 'DF' > "$D/repo/flask_app/Dockerfile"
FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir flask pyopenssl
COPY . .
EXPOSE 5050
CMD ["python", "flask_app.py"]
DF

cat << 'DF' > "$D/repo/flask_app_login/Dockerfile"
FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir flask pyopenssl
COPY . .
EXPOSE 5555
CMD ["python", "flask_app_login.py"]
DF

sudo docker build -t flask-app-img "$D/repo/flask_app"
sudo docker build -t flask-login-img "$D/repo/flask_app_login"
sudo docker run -d --name flask_app_c -p 5050:5050 flask-app-img
sudo docker run -d --name flask_login_c -p 5555:5555 flask-login-img
echo "Docker deployment voltooid!"
