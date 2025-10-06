#!/bin/bash
exec 3>&1 4>&2
trap 'exec 2>&4 1>&3' 0 1 2 3
exec 1>/var/log/container/airflow-worker-startup-${HOSTNAME}.log 2>&1

echo "pip installing requirements.txt"
pip3 install --no-cache-dir -r ${PROJECT_HOME}/requirements.txt

DIRS=(
  "/data/downloads/taxi"
  "/data/downloads/weather"
  "/data/processed/taxi"
  "/data/processed/weather"
)

echo "Ensuring data directories exist..."
for d in "${DIRS[@]}"; do
  mkdir -p "$d"
done

echo "Starting Airflow Worker"
exec airflow celery worker

#tail -f /dev/null