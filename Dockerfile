FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    iputils-ping \
    dnsutils \
    traceroute \
    net-tools \
    iproute2 \
    curl && \
    apt-get clean

WORKDIR /app

COPY . .

RUN chmod +x network-tool.sh

CMD ["./network-tool.sh"]
