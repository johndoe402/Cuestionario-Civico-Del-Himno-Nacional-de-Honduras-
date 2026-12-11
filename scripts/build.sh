#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

DOCUMENT=src/cuestionario_himno_nacional.typ
PDF=cuestionario_himno_nacional.pdf
SITE_DIR=${SITE_DIR:-_site}
SITE_URL=${SITE_URL:-https://johndoe402.github.io/Cuestionario-Civico-Del-Himno-Nacional-de-Honduras-/}

if [ -z "${SOURCE_DATE_EPOCH:-}" ]; then
  SOURCE_DATE_EPOCH=$(git log -1 --format=%ct -- src 2>/dev/null || true)
fi
if [ -z "$SOURCE_DATE_EPOCH" ]; then
  SOURCE_DATE_EPOCH=$(date +%s)
fi
export SOURCE_DATE_EPOCH

VERSION=${VERSION:-$(git rev-parse --short=7 HEAD 2>/dev/null || date +%s)}
DATE=$(date -u -d "@$SOURCE_DATE_EPOCH" +%F)

echo "Building the PDF..."
typst compile "$DOCUMENT" "$PDF"

echo "Building the site in $SITE_DIR/..."
rm -rf "$SITE_DIR"
mkdir -p "$SITE_DIR"

typst compile --features html --format html "$DOCUMENT" "$SITE_DIR/index.html"
perl -0pi -e 'BEGIN { local $/; open my $f, "<", "web/head.html"; $h = <$f> } s#</head>#$h</head>#' "$SITE_DIR/index.html"
perl -pi -e "s/__FECHA__/$DATE/" "$SITE_DIR/index.html"
perl -pi -e "s/(estilo\.css|nav\.js)\"/\$1?v=$VERSION\"/g" "$SITE_DIR/index.html"

TSC=tsc
if [ -x node_modules/.bin/tsc ]; then
  TSC=node_modules/.bin/tsc
fi
"$TSC" -p tsconfig.json --outDir "$SITE_DIR/js"

typst compile "$DOCUMENT" "$SITE_DIR/portada.png" --pages 1 --ppi 100

perl scripts/markdown.pl "$SITE_DIR/index.html" "$SITE_URL" > "$SITE_DIR/index.md"
cp "$SITE_DIR/index.md" "$SITE_DIR/llms-full.txt"

cp -r web/css src/images "$SITE_DIR/"
cp web/static/* "$PDF" "$SITE_DIR/"

echo "Done: $PDF and $SITE_DIR/"
