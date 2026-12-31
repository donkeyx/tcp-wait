# Image builds from source, including CI and tag publishes.
# GoReleaser now ships binaries only; docker.yml builds this file.
FROM golang:1.27.5-alpine3.25@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
WORKDIR /src
COPY go.mod go.sum* ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -ldflags "-s -w" -o /tcp-wait ./cmd/tcp-wait

# Distroless static: CA certs for HTTPS/TLS probes, no shell or package manager.
# The CLI is a static CGO_ENABLED=0 binary, so this stays compatible with init/wait use.
FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
LABEL org.opencontainers.image.source="https://github.com/donkeyx/tcp-wait"
LABEL org.opencontainers.image.title="tcp-wait"
LABEL org.opencontainers.image.description="Wait for network endpoints (tcp/http/redis/postgres/file)"
LABEL maintainer="David Binney <donkeysoft@gmail.com>"
COPY --from=builder /tcp-wait /usr/local/bin/tcp-wait
USER 65532:65532
ENTRYPOINT ["/usr/local/bin/tcp-wait"]
