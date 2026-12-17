FROM dumbwareio/dumbterm:latest

# 1. Copiamos el cliente de Docker
COPY --from=docker:27-cli /usr/local/bin/docker /usr/local/bin/docker

# 2. Creamos un script que arrancará un contenedor efímero por cada sesión
RUN printf '#!/bin/sh\nexec docker run -it --rm --memory=512m --cpus=0.5 ubuntu:latest bash\n' > /usr/local/bin/ephemeral-shell.sh && \
    chmod +x /usr/local/bin/ephemeral-shell.sh

# 3. Forzamos a DumbTerm a usar este script como su terminal por defecto
ENV SHELL=/usr/local/bin/ephemeral-shell.sh
