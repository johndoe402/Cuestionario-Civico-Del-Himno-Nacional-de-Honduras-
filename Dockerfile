FROM alpine:3.21

ARG TYPST_VERSION=0.15.1
ARG TYPESCRIPT_VERSION=7.0.2
ARG TARGETARCH

RUN apk add --no-cache perl git coreutils nodejs npm \
  && npm install -g --no-audit --no-fund "typescript@${TYPESCRIPT_VERSION}" \
  && tsc --version \
  && apk add --no-cache --virtual .fetch curl xz \
  && case "$TARGETARCH" in arm64) ARCH=aarch64 ;; *) ARCH=x86_64 ;; esac \
  && curl -sSL "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-${ARCH}-unknown-linux-musl.tar.xz" \
    | tar -xJ --strip-components=1 -C /usr/local/bin "typst-${ARCH}-unknown-linux-musl/typst" \
  && apk del .fetch \
  && git config --system --add safe.directory '*' \
  && typst --version

WORKDIR /project

CMD ["sh", "scripts/build.sh"]
