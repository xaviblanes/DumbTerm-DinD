FROM dumbwareio/dumbterm:latest

COPY --from=docker:27-cli /usr/local/bin/docker /usr/local/bin/docker

RUN apt-get update && apt-get install -y docker.io

RUN apt-get update && apt-get install -y docker.io && \
    apt-get install -y --no-install-recommends docker-cli && \
    rm -rf /var/lib/apt/lists/*
