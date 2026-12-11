FROM alpine:3.21

ARG TYPST_VERSION=0.15.1
ARG TARGETARCH

RUN apk add --no-cache perl git coreutils \
  && apk add --no-cache --virtual .descarga curl xz \
  && case "$TARGETARCH" in arm64) ARQUITECTURA=aarch64 ;; *) ARQUITECTURA=x86_64 ;; esac \
  && curl -sSL "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-${ARQUITECTURA}-unknown-linux-musl.tar.xz" \
    | tar -xJ --strip-components=1 -C /usr/local/bin "typst-${ARQUITECTURA}-unknown-linux-musl/typst" \
  && apk del .descarga \
  && git config --system --add safe.directory '*' \
  && typst --version

WORKDIR /proyecto

CMD ["sh", "construir.sh"]
