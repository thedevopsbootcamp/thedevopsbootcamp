FROM ubuntu:20.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    strongswan \
    iptables \
    net-tools \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

COPY ipsec.conf /etc/ipsec.conf
COPY ipsec.secrets /etc/ipsec.secrets
COPY setup.sh /setup.sh
RUN chmod +x /setup.sh

CMD ["/setup.sh"] 