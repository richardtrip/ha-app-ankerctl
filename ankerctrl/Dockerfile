ARG BUILD_FROM

# Stage 1: Bouw de Go-binary vanuit GitHub
FROM golang:1.25-alpine AS builder

RUN apk add --no-cache git gcc musl-dev

WORKDIR /src
RUN git clone --depth 1 https://github.com/Django1982/ankerctl_go_remake.git .

RUN go build -o /ankerctl ./cmd/ankerctl/

# Stage 2: Runtime image op basis van Home Assistant base
FROM $BUILD_FROM

RUN apk add --no-cache \
    ffmpeg \
    ca-certificates \
    tzdata

COPY --from=builder /ankerctl /usr/local/bin/ankerctl
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
