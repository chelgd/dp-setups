#!/usr/bin/env bash
set -euo pipefail

exec 3>&1 4>&2
trap 'exec 1>&3 2>&4' EXIT
exec 1>> /var/log/container/airflow-init.log 2>&1

echo "[$(date --iso-8601=seconds)] Running DB migrations…"
airflow db migrate

echo "[$(date --iso-8601=seconds)] Ensuring admin user exists…"
# This will fail harmlessly if the user already exists
airflow users create \
  --username admin \
  --firstname Admin \
  --lastname User \
  --role Admin \
  --email admin@example.com \
  --password admin