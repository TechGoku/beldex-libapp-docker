FROM devinsa/mymonerolibappjs:latest

LABEL maintainer="Beldex Project"
LABEL description="Beldex LibApp Docker build environment"

USER root

RUN apt-get update && \
    apt-get install -y curl vim && \
    rm -rf /var/lib/apt/lists/*

COPY ./my-patch.sh /usr/local/bin/my-patch.sh
RUN chmod +x /usr/local/bin/my-patch.sh && /usr/local/bin/my-patch.sh

ENV BELDEX_DOCKER=1

