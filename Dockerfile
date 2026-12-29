# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:0927a69e8e51ee2a7c8a9eebd81faf0dc9b363f3192a7e84f8c9b41635565f3c
ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG LIBRESPEED_VERSION=1.1.6

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/librespeed-docker"

# ---- Stage 1: compile LibreSpeed (speedtest-go) with patched Go deps -------
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG LIBRESPEED_VERSION
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    git clone --depth 1 --branch "v${LIBRESPEED_VERSION}" https://github.com/librespeed/speedtest-go.git /src; \
    go get \
        golang.org/x/crypto@v0.62.0 \
        golang.org/x/net@v0.65.0 \
        golang.org/x/sys@v0.51.0 \
        golang.org/x/text@v0.45.0 \
        golang.org/x/image@v0.49.0 \
        github.com/go-chi/chi/v5@v5.5.0 \
        go.etcd.io/bbolt@v1.5.1 \
        github.com/sirupsen/logrus@v1.10.2; \
    go mod tidy; \
    CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -ldflags="-s -w" -o /out/speedtest .; \
    install -d /opt/notices; \
    install -m 0644 LICENSE /opt/notices/LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 librespeed; \
    useradd --uid 1000 --gid 1000 --home-dir /data --create-home --shell /usr/sbin/nologin librespeed; \
    install -d -m 0755 /etc/librespeed

COPY --from=builder /out/speedtest /usr/local/bin/speedtest
COPY --from=builder /opt/notices/ /usr/share/doc/librespeed-notices/
COPY settings.toml /etc/librespeed/settings.toml

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG LIBRESPEED_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /data
VOLUME ["/data"]
EXPOSE 8989/tcp

USER librespeed

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8989/empty"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/speedtest"]
CMD ["-c", "/etc/librespeed/settings.toml"]

LABEL org.opencontainers.image.title="LibreSpeed (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch LibreSpeed (speedtest-go) HTML5 speedtest server compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/librespeed" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${LIBRESPEED_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="LGPL-3.0-only AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.librespeed.upstream_version="${LIBRESPEED_VERSION}"
