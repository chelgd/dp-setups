FROM chelgd/python:0.1

# Environment variables for Airflow setup
ENV AIRFLOW_HOME=/opt/airflow    

# Build args
ARG AIRFLOW_PYTHON_VERSION=3.12
ARG AIRFLOW_VERSION=3.0.2
ARG CONSTRAINT_URL=https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${AIRFLOW_PYTHON_VERSION}.txt


# Create airflow user, folders, and permissions
USER root

RUN mkdir -p ${AIRFLOW_HOME}/dags ${AIRFLOW_HOME}/logs ${AIRFLOW_HOME}/plugins \
 && groupadd --gid 50000 airflow \
 && useradd --uid 50000 --gid airflow --home-dir ${AIRFLOW_HOME} --shell /bin/bash airflow \
 && chown -R airflow:airflow ${AIRFLOW_HOME}

WORKDIR ${AIRFLOW_HOME}

COPY /configs/airflow/requirements.txt ${AIRFLOW_HOME}/requirements.txt

# Install Apache Airflow with extras (Celery, Redis, Postgres)
RUN pip3 install --no-cache-dir \
    "apache-airflow[celery,postgres,redis]==${AIRFLOW_VERSION}" \
    --constraint "${CONSTRAINT_URL}" \

    && pip3 install --no-cache-dir -r requirements.txt \
    && rm requirements.txt

USER airflow

WORKDIR ${AIRFLOW_HOME}