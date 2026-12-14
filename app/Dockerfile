# Image de base maintenue : l'ancienne (Debian buster, en fin de vie) était bloquée par le scan.
FROM python:3.12-slim
# L'image de base a du retard sur les correctifs de sécurité de Debian : on les applique au build.
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
ARG VERSION=dev
ENV VERSION=$VERSION
EXPOSE 8080
USER 1000
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "1", "app:creer_app()"]
