FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir flask pyopenssl
COPY . .
EXPOSE 5050
CMD ["python", "flask_app.py"]
