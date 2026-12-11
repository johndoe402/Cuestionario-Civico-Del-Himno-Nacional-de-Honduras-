#!/bin/sh
set -eu

DOCUMENTO=cuestionario_himno_nacional.typ
PDF=cuestionario_himno_nacional.pdf
SITIO=${SITIO:-_site}
URL_SITIO=${URL_SITIO:-https://johndoe402.github.io/Cuestionario-Civico-Del-Himno-Nacional-de-Honduras-/}

if [ -z "${SOURCE_DATE_EPOCH:-}" ]; then
  SOURCE_DATE_EPOCH=$(git log -1 --format=%ct -- '*.typ' 2>/dev/null || true)
fi
if [ -z "$SOURCE_DATE_EPOCH" ]; then
  SOURCE_DATE_EPOCH=$(date +%s)
fi
export SOURCE_DATE_EPOCH

VERSION=${VERSION:-$(git rev-parse --short=7 HEAD 2>/dev/null || date +%s)}
FECHA=$(date -u -d "@$SOURCE_DATE_EPOCH" +%F)

echo "Compilando el PDF..."
typst compile "$DOCUMENTO" "$PDF"

echo "Preparando el sitio en $SITIO/..."
rm -rf "$SITIO"
mkdir -p "$SITIO"

typst compile --features html --format html "$DOCUMENTO" "$SITIO/index.html"
perl -0pi -e 'BEGIN { local $/; open my $f, "<", "web/head.html"; $h = <$f> } s#</head>#$h</head>#' "$SITIO/index.html"
perl -pi -e "s/__FECHA__/$FECHA/" "$SITIO/index.html"
perl -pi -e "s/(estilo\.css|nav\.js)\"/\$1?v=$VERSION\"/g" "$SITIO/index.html"

typst compile "$DOCUMENTO" "$SITIO/portada.png" --pages 1 --ppi 100

perl web/markdown.pl "$SITIO/index.html" "$URL_SITIO" > "$SITIO/index.md"
cp "$SITIO/index.md" "$SITIO/llms-full.txt"

cp web/estilo.css web/nav.js web/sitemap.xml web/favicon.svg web/apple-touch-icon.png \
  web/robots.txt web/llms.txt "$PDF" "$SITIO/"

echo "Listo: $PDF y $SITIO/"
