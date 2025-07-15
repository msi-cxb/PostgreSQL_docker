FROM postgres:17.5

RUN apt update && apt install -y \
    wget \
    gnupg \
    lsb-release \
    procps \
    sudo \
    vim \
    grep \
    && rm -rf /var/lib/apt/lists/*
