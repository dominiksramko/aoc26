FROM alpine:3.25
RUN apk upgrade --no-cache
RUN apk add bash
RUN apk add mono
RUN apk add dart-sdk --repository=https://dl-cdn.alpinelinux.org/alpine/edge/testing
RUN apk add go
RUN apk add nodejs
RUN apk add php84
RUN apk add python3
ENV TERM=linux
COPY solutions /solutions
ADD entrypoint.sh /entrypoint.sh
ENTRYPOINT ["bash", "/entrypoint.sh"]
