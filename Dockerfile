FROM alpine:latest
ARG TARGETPLATFORM


ADD if [ "$TARGETPLATFORM" = "linux\arm64" ]; then  rc2-daemon-v1.2.0-beta-linux-arm64.tar.gz /; else rc2-daemon-v1.2.0-beta-linux-x64.tar.gz /
WORKDIR /opt/rc2-daemon

RUN apk update \
&& apk upgrade 

CMD ["/opt/rc2-daemon"]
