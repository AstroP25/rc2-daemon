FROM debian:bookworm-slim
ARG TARGETARCH
ENV VERSION=v1.2.0-beta

ADD rc2-daemon-${VERSION}-linux-${TARGETARCH}.tar.gz /

WORKDIR /opt/rc2-daemon

RUN apt update \
&& apt upgrade -y \
&& apt install -y libicu-dev libsdl2-dev \
&& echo "Build Architecture is ${TARGETARCH}" 

CMD ["./daemon","-c","config.yml"]
