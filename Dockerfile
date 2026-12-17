FROM dumbwareio/dumbterm:latest

COPY --from=docker:27-cli /usr/local/bin/docker /usr/local/bin/docker

RUN printf '#!/bin/sh\nexec docker run -it --rm --add-host dind:host-gateway -e DOCKER_HOST=tcp://dind:2375 docker:27-cli sh\n' > /usr/local/bin/ephemeral-shell.sh && \
    chmod +x /usr/local/bin/ephemeral-shell.sh && \
    echo 'exec /usr/local/bin/ephemeral-shell.sh' >> /root/.bashrc
