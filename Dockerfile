FROM alpine:latest

ADD rc2-daemon-v1.2.0-beta-linux-x64.tar.gz /
WORKDIR /opt/rc2-daemon

RUN apk update \
&& apk upgrade 

CMD ["/opt/rc2-daemon"]
