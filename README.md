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
   ```

## CML-lab (volledig herbouwen na een sandbox-wipe)
`cml/flask-deploy-lab.yaml` bevat de hele CML-topologie inclusief configs:
router-1 (IOL, NAT + static PAT + VPN-retourroutes), SW2 en ubuntu-te
(cloud-init: vast IP via netplan, Docker, beide containers met `--restart unless-stopped`).

1. CML → **Import Lab** → kies `cml/flask-deploy-lab.yaml`.
2. Controleer: `ext-conn-1` = Bridge, `ext-conn-2` = NAT.
3. **Start Lab** en wacht 5–10 minuten.
4. Test: `curl -i http://10.10.20.210:50505` en `curl -ik https://10.10.20.210:50506`.

Voortgang op ubuntu-te: `sudo tail -f /var/log/lab-provision.log`.
Deze repo moet **publiek** zijn, anders kan ubuntu-te hem niet klonen.
