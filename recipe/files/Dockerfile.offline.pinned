# GENERATED L-009 hermetic build (--network=none, SBOM+SLSA-attestation-producing).
# Pinned bases from BASE_IMAGE_DIGESTS.lock; vendored Go tree + debs from Dockerfile.vendor.
FROM golang:1.26.11-bookworm@sha256:dc40a13b61304647ed7e5d581d246b86413dfc29d63c6d018310feb93cd98fc0 AS build_syncthing
WORKDIR /src
COPY vendored/syncthing-src/ .
ENV CGO_ENABLED=0 GOTOOLCHAIN=local GOWORK=off GOFLAGS="-mod=vendor -buildvcs=false" GOPROXY=off SOURCE_DATE_EPOCH=1796194304
RUN go build -trimpath -tags "noupgrade" -ldflags='-s -w -X github.com/syncthing/syncthing/lib/build.Version=v2.1.7 -X github.com/syncthing/syncthing/lib/build.Tags=noupgrade' -o /syncthing ./cmd/syncthing && /syncthing --version && \
    { readelf -lW /syncthing | sed -n 's/.*Requesting program interpreter: \(.*\)]$/\1/p'; readelf -dW /syncthing | sed -n 's/.*Shared library: \[\(.*\)\]$/\1/p'; } > /syncthing.needs
# rs-probe: the HEALTHCHECK helper (standard library only, from the kit's rs-probe.go)
FROM golang:1.26.11-bookworm@sha256:dc40a13b61304647ed7e5d581d246b86413dfc29d63c6d018310feb93cd98fc0 AS build_rs_probe
WORKDIR /probe
COPY rs-probe.go main.go
COPY rs-probe.mod go.mod
ENV CGO_ENABLED=0 GOTOOLCHAIN=local GOFLAGS="-buildvcs=false" GOPROXY=off SOURCE_DATE_EPOCH=1796194304
RUN go build -trimpath -ldflags='-s -w' -o /rs-probe .
# the chiselled rootfs (vendored/chisel, cut by Dockerfile.vendor), the service user, the binaries
FROM ubuntu:24.04@sha256:261d8cb462e9e7dba34577fd5e443220b1d9cc650157958bbab4523a5c5124e2 AS rootfs
ARG SOURCE_DATE_EPOCH=1796194304
ADD vendored/chisel/rootfs.tar /rootfs/
RUN printf 'syncthing:x:999:999::/var/syncthing:/bin/sh\n' >> /rootfs/etc/passwd && printf 'syncthing:x:999:\n' >> /rootfs/etc/group && \
    mkdir -p /rootfs/var/syncthing /rootfs/var/syncthing/config /rootfs/var/syncthing/config/index-v2 && chown -R 999:999 /rootfs/var/syncthing /rootfs/var/syncthing/config /rootfs/var/syncthing/config/index-v2
COPY --from=build_syncthing /syncthing /rootfs/usr/bin/syncthing
COPY --from=build_syncthing /syncthing.needs /tmp/needs/syncthing
COPY --from=build_rs_probe /rs-probe /rootfs/usr/local/bin/rs-probe
COPY readystack-entrypoint.sh /rootfs/usr/local/bin/readystack-entrypoint.sh
RUN chmod 755 /rootfs/usr/bin/syncthing /rootfs/usr/local/bin/rs-probe && \
    chown 999:999 /rootfs/usr/local/bin/readystack-entrypoint.sh && \
    chmod 0755 /rootfs/usr/local/bin/readystack-entrypoint.sh
RUN --mount=type=bind,source=vendored/chisel,target=/chisel set -eu; \
    for n in /tmp/needs/*; do while read -r lib; do [ -n "$lib" ] || continue; \
      case "$lib" in /*) [ -e "/rootfs$lib" ] ;; *) [ -n "$(find /rootfs/usr/lib /rootfs/usr/lib64 -name "$lib" 2>/dev/null | head -1)" ] ;; esac || \
      { echo "$(basename "$n") needs $lib, which the chiselled rootfs does not have: add its slice to runtime_base.slices" >&2; exit 1; }; \
    done < "$n"; done; rm -rf /tmp/needs; \
    [ -e /rootfs/etc/os-release ] || { echo "no /etc/os-release: base-files_release-info is missing" >&2; exit 1; }; \
    [ "$(grep -c '^Package: ' /rootfs/var/lib/dpkg/status)" = "$(wc -l < /chisel/packages.tsv)" ] || \
      { echo "/var/lib/dpkg/status does not list every package of vendored/chisel/packages.tsv" >&2; exit 1; }; \
    rm -rf /rootfs/var/log/dpkg.log /rootfs/var/log/alternatives.log /rootfs/var/log/apt /rootfs/var/cache/ldconfig/aux-cache /rootfs/var/cache/fontconfig
FROM scratch
ARG SOURCE_DATE_EPOCH=1796194304
COPY --from=rootfs /rootfs/ /
ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin STHOMEDIR=/var/syncthing/config STGUIADDRESS=0.0.0.0:8384 HOME=/var/syncthing
LABEL org.opencontainers.image.licenses="MPL-2.0"
LABEL org.opencontainers.image.title="Syncthing"
LABEL org.opencontainers.image.description="Syncthing synchronizes your files across devices using direct peer-to-peer connections, keeping your data private and under your control. Your files are stored only on your own devices, and all of Syncthing's state (its configuration, device identity and an embedded SQLite index) stays in one local directory, with no external database server."
LABEL org.opencontainers.image.source="https://github.com/readystack-dev/syncthing"
LABEL org.opencontainers.image.version="v2.1.7-CE-ubuntu24.04-r6"
LABEL org.opencontainers.image.revision="d6d0181f7d466381c4b39ec8fd944c364f939b32"
LABEL readystack.upstream.source="https://github.com/syncthing/syncthing"
LABEL org.opencontainers.image.url="https://readystack.dev/products/syncthing"
LABEL org.opencontainers.image.documentation="https://github.com/readystack-dev/syncthing#readme"
LABEL org.opencontainers.image.authors="ReadyStack <contact@readystack.dev>"
LABEL org.opencontainers.image.vendor="ReadyStack.dev"
HEALTHCHECK --interval=5s --timeout=30s --start-period=15s \
  CMD /usr/local/bin/rs-probe http://127.0.0.1:8384/rest/noauth/health || exit 1
USER syncthing
EXPOSE 8384 22000 21027
ENTRYPOINT ["/usr/local/bin/readystack-entrypoint.sh"]
