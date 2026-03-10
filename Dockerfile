# syntax=docker/dockerfile:1

ARG NODE_IMAGE_TAG=20-bookworm
FROM node:${NODE_IMAGE_TAG}

ENV PI_USER=pi \
    PI_HOME=/home/pi \
    WORKSPACE=/workspace \
    PI_VERSION=latest \
    NPM_CONFIG_PREFIX=/home/pi/.npm-global \
    PI_CODING_AGENT_DIR=/home/pi/.pi

# Install packages commonly needed when hacking inside pi.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      git \
      curl \
      ca-certificates \
      build-essential \
      python3 \
      python3-pip \
      openssh-client \
      unzip \
      zip \
      ripgrep \
      less \
      vim \
      fish \
      neovim \
      rsync && \
    rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash ${PI_USER}

# Prepare workspace that will usually be bind-mounted from the host.
RUN mkdir -p ${WORKSPACE} && \
    chown -R ${PI_USER}:${PI_USER} ${WORKSPACE} ${PI_HOME}

USER ${PI_USER}
WORKDIR ${WORKSPACE}

ENV PATH="${NPM_CONFIG_PREFIX}/bin:${PATH}"

RUN npm install -g @mariozechner/pi-coding-agent@${PI_VERSION}

ENTRYPOINT ["pi"]
CMD []
