FROM alpine:latest AS builder

RUN apk add --no-cache build-base
COPY ./src /src
RUN cd /src && make clean all

FROM alpine:latest
RUN apk add --no-cache tini
COPY --from=builder /src/tracker /tracker

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/tracker"]
