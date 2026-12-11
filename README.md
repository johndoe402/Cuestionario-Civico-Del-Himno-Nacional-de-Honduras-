# Cuestionario Cívico del Himno Nacional de Honduras

Transcripción del *Cuestionario Cívico del Himno Nacional de Honduras* con sus preguntas y respuestas, las gráficas de la Bandera Nacional, la letra del Himno y la explicación de cada estrofa.

**Ver en línea:** https://johndoe402.github.io/Cuestionario-Civico-Del-Himno-Nacional-de-Honduras-/

## Estructura

```
├── src/                              Documento en Typst
│   ├── cuestionario_himno_nacional.typ   Documento principal
│   ├── estilo.typ                        Estilos y funciones (PDF y web)
│   ├── figuras.typ                       Gráficas de la Bandera
│   ├── himno.typ                         Letra del Himno
│   └── images/                           Retratos de los autores
├── web/                              Piezas del sitio
│   ├── head.html                         Metadatos, SEO y enlaces
│   ├── css/                              Estilos
│   ├── ts/                               Navegación (TypeScript)
│   └── static/                           robots.txt, llms.txt, sitemap.xml e íconos
├── scripts/
│   ├── build.sh                          Genera el PDF y el sitio en _site/
│   └── markdown.pl                       Convierte la página a Markdown
├── .github/workflows/                CI: publicación en GitHub Pages y prueba de Docker
├── Dockerfile, compose.yaml          Entorno de compilación portable
├── package.json, tsconfig.json       Configuración de TypeScript
└── cuestionario_himno_nacional.pdf   PDF generado
```

## Compilar

Con Docker:

```sh
docker compose run --rm build
docker compose up site    # http://localhost:8080
```

Sin Docker (requiere Typst 0.15.1, Node.js y Perl):

```sh
npm install
npm run build
```
