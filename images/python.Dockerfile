FROM ubuntu:20.04

ARG DEBIAN_FRONTEND=noninteractive

# ENVs
# Avoid Python writing .pyc and buffering logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PATH="/home/ubuntu/.local/bin":$PATH

ARG PYTHON_VERSION=3.12.3

######################### установка общих компонентов #########################
RUN apt-get update \
&& apt-get -y upgrade \
&& apt-get -y install \
    ### GENERAL UTILITIES ###
    # root user tools
    sudo \
    # Build tools
    build-essential \
    # Tools for downloading files from the internet.
    curl wget \
    # Text editors
    nano \
    # Version control
    git \
    ### PYTHON BUILD TOOLS & LIBRARIES ###
    #for SSL support, e.g., ssl and hashlib modules
    libssl-dev \
    # for compression support, e.g., zipfile, gzip, bz2, etc.
    zlib1g zlib1g-dev \
    # for sqlite3 module
    libsqlite3-dev \
    # for
    libbz2-1.0 libbz2-dev \
    # for ctypes and other FFI features
    libffi-dev \
    # Remove existing system Python
    && apt remove --purge python3 python3.* -y \
    && apt autoremove -y \
    && rm -rf /usr/bin/python3 /usr/local/lib/python3* \
    # Create ubuntu user
    && groupadd -g 1001 ubuntu && \
    useradd -m -u 1001 -g ubuntu ubuntu && \
    echo "ubuntu ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/ubuntu && \
    chmod 0440 /etc/sudoers.d/ubuntu


WORKDIR /home/ubuntu


RUN wget https://www.python.org/ftp/python/${PYTHON_VERSION}/Python-${PYTHON_VERSION}.tgz \
&& tar -xf Python-${PYTHON_VERSION}.tgz


WORKDIR /home/ubuntu/Python-${PYTHON_VERSION}

RUN ./configure --enable-optimizations \
    && make -j $(nproc) \
    && make install \
    && ln -sf /usr/local/bin/python3.12 /usr/bin/python3 \
    && ln -sf /usr/local/bin/pip3.12 /usr/bin/pip3 \
    && rm -rf /home/ubuntu/Python-${PYTHON_VERSION} \
    /var/lib/apt/lists/* \
    && curl -LsSf https://astral.sh/uv/install.sh | sh \
    && mv /root/.local/bin/uv /usr/local/bin/uv

USER ubuntu

WORKDIR /home/ubuntu