FROM dumbwareio/dumbterm:latest
RUN apt-get update && apt-get install -y docker.io

RUN apt-get update && apt-get install -y docker.io && \
    apt-get install -y --no-install-recommends docker-cli && \
    rm -rf /var/lib/apt/lists/*
