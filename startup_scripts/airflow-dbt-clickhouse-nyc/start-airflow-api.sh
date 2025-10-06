#!/bin/bash
exec 3>&1 4>&2
trap 'exec 2>&4 1>&3' 0 1 2 3
exec 1>/var/log/container/airflow-api-startup.log 2>&1

echo "pip installing requirements.txt"
pip3 install --no-cache-dir -r ${PROJECT_HOME}/requirements.txt

echo "[$(date --iso-8601=seconds)] Starting Airflow API server (formerly webserver)…"
exec airflow api-server