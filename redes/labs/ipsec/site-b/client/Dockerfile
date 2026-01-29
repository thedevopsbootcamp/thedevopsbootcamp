FROM ubuntu:20.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    iproute2 \
    iputils-ping \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

COPY setup-routes.sh /setup-routes.sh
RUN chmod +x /setup-routes.sh

CMD ["/setup-routes.sh"] 