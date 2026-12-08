FROM golang:1.27 AS builder

WORKDIR /app

# The base image pins the toolchain to its own patch release and sets
# GOTOOLCHAIN=local, so a go.mod requiring a newer patch than the image
# ships would fail go mod download until the image catches up. auto lets
# go fetch the exact toolchain go.mod declares instead of waiting on that.
ENV GOTOOLCHAIN=auto

# Copia solo i file delle dipendenze prima per sfruttare la cache
COPY go.mod go.sum ./
RUN go mod download

# Copia il codice sorgente e builda
COPY *.go ./
ARG VERSION=dev
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -ldflags="-s -w -X main.version=${VERSION}" -o ./bin/multicheck && \
    strip ./bin/multicheck

# Pinned to a supported Alpine release (EOL 2028-11) instead of latest, so a rebuild
# never jumps to a new release unannounced. Bump it together with dependency audits.
FROM alpine:3.25

# Pull Alpine security fixes published after the base image tag was last rebuilt
# (the tag can lag the Alpine repos by weeks: 1.6.17 shipped openssl 3.5.9-r0 and
# busybox -r31 with fixes already available). Same pattern as frontend/Dockerfile:
# APK_REFRESH changes on every CI run, so the CI layer cache cannot replay an old
# package set while the base image digest is unchanged.
ARG APK_REFRESH=local
RUN apk upgrade --no-cache

WORKDIR /app

# Copia file dal builder
COPY --from=builder --chown=root:root /app/bin/multicheck .
COPY --chown=root:root config.toml .

# Crea utente, imposta permessi in un singolo layer
RUN addgroup -g 1000 appgroup && \
    adduser -D -u 1000 -G appgroup appuser && \
    chmod 755 /app/multicheck && \
    chmod 644 /app/config.toml

USER appuser

EXPOSE 8080

CMD ["./multicheck"]