# Automated Deployment of Flask Applications

Geautomatiseerde deployment van twee Flask-applicaties (`flask_app` en `flask_app_login`) op een Ubuntu Linux-server met Python Virtual Environments (`venv`) en Docker.

## Applicaties
- **`flask_app/`**: Eenvoudige Flask-applicatie die de huidige datum en tijd toont op poort `5050`.
- **`flask_app_login/`**: Flask-applicatie met gebruikersregistratie en login (plaintext V1 en SHA-256 hashed V2) op poort `5555` met HTTPS (`adhoc` SSL).

## Installatie & Gebruik (Python `venv`)
1. Maak en activeer een virtual environment:
   ```bash
   python3 -m venv .venv_flask
   source .venv_flask/bin/activate