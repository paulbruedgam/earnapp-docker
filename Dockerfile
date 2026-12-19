FROM debian:trixie-slim@sha256:353279db7fe205451ab3aaf24621c31ce51c344b72fc8a1e9e8003dc03833747

LABEL org.opencontainers.image.authors "Paul Brüdgam"
LABEL org.opencontainers.image.description "Multi-Arch Docker-Image for https://earnapp.com/"
LABEL org.opencontainers.image.source "https://github.com/paulbruedgam/earnapp-docker"
LABEL org.opencontainers.image.url "https://github.com/paulbruedgam/earnapp-docker"
LABEL org.opencontainers.image.title "Earnapp Docker"

ENV DEBIAN_FRONTEND=noninteractive

COPY ./earnapp_init.sh /usr/local/bin/

# Changing this value rebuilds the apt layer below; the workflow sets it weekly
ARG APT_LAYER_VERSION=none
# hadolint ignore=DL3008
RUN apt-get update -qq \
    && apt-get upgrade -y \
    && apt-get install --no-install-recommends -y \
        ca-certificates \
        wget \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && /usr/local/bin/earnapp_init.sh

COPY ./docker-entrypoint.d/ /docker-entrypoint.d/
COPY ./docker-entrypoint.sh /

VOLUME [ "/etc/earnapp" ]

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["earnapp", "run"]
