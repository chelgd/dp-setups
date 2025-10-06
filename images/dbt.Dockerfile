FROM chelgd/python:0.1 AS base

# non-root user
ARG USER=dbt
ARG UID=1000
ARG GID=1000

# Build-time pins
ARG DBT_VERSION=1.10.13
ARG DBT_ADAPTER=clickhouse

USER root

RUN groupadd -g "${GID}" "${USER}" \
    && useradd -m -u "${UID}" -g "${GID}" -s /bin/bash "${USER}" \
    && mkdir -p /home/${USER}/.dbt \
    && chown -R ${USER}:${USER} /home/${USER} \
    # Default: install dbt-core + chosen adapter
    && pip3 install --no-cache-dir \
    "dbt-core${DBT_VERSION:+==${DBT_VERSION}}" \
    "dbt-${DBT_ADAPTER}"

# Switch to non-root
USER ${USER}