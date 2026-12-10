# Cuestionario Cívico del Himno Nacional de Honduras

Transcripción en [Typst](https://typst.app) del *Cuestionario Cívico del Himno Nacional de Honduras* (Francisco Arístides Medina M.). Incluye:

- Las preguntas y respuestas (secciones A a F).
- Las gráficas para doblar y confeccionar la Bandera Nacional.
- La letra del Himno Nacional.
- El argumento y la explicación de cada estrofa.

- **Ver en línea (GitHub Pages):** https://gau5ss.github.io/Cuestionario-C-vico-Del-Himno-Nacional-de-Honduras-/
- **Repositorio:** https://github.com/gaU5ss/Cuestionario-C-vico-Del-Himno-Nacional-de-Honduras-
- **Descargar el PDF:** [`cuestionario_himno_nacional.pdf`](cuestionario_himno_nacional.pdf)

Para descargar el repositorio:

```powershell
git clone https://github.com/gaU5ss/Cuestionario-C-vico-Del-Himno-Nacional-de-Honduras-.git
```

## Estructura del repositorio

| Archivo | Para qué sirve |
| --- | --- |
| `cuestionario_himno_nacional.typ` | El contenido del documento: portada, índice, preguntas, himno y explicación. Aquí se hacen casi todos los cambios. |
| `estilo.typ` | El formato: tamaño de letra, márgenes, colores, títulos y funciones como `qa`, `lista` y `explicacion`. |
| `figuras.typ` | Las gráficas: el compás de cuatro cuartos, el doblado de la Bandera (D) y la figura para confeccionarla (E). |
| `himno.typ` | La letra del coro y de las siete estrofas. |
| `cuestionario_himno_nacional.pdf` | El PDF compilado. GitHub Actions lo actualiza solo. |
| `web/index.html` | La página de GitHub Pages que muestra el PDF y el botón de descarga. |
| `.github/workflows/pages.yml` | Compila el `.typ` con Typst, actualiza el PDF y publica la página. |

No hace falta subir el PDF a mano: el GitHub Action lo vuelve a generar desde el `.typ` en cada `git push`.

## Cómo actualizar el documento

### 1. Editar los archivos `.typ`

Abre `cuestionario_himno_nacional.typ` y haz el cambio. Algunas guías:

- **Pregunta nueva o corregida:** cada pregunta usa la función `qa`. La pregunta va en el primer corchete y la respuesta en el segundo:

  ```typst
  #qa(101)[¿Pregunta?][
    Respuesta. Puede ocupar varias líneas: un salto de línea
    simple se lee como un espacio.
  ]
  ```

  Para empezar un párrafo nuevo dentro de la respuesta, deja una línea en blanco.

- **Lista con incisos** (a., b., c., …): usa `#lista(...)` igual que en la pregunta 75.
- **Nueva sección** (aparece sola en el índice):
  - `= Título` crea un capítulo y empieza en una página nueva.
  - `== Título` crea una sección.
  - `=== Título` crea una subsección.
- **Letra del himno:** está en `himno.typ`, en `letra-coro` y de `letra-1` a `letra-7`. Si cambias una, se actualiza tanto en el himno como en su explicación.
- **Tamaño de letra, márgenes y espaciado:** están en `estilo.typ`, dentro de `plantilla`, en `set page(...)`, `set text(...)` y `set par(...)`.
- **Gráficas:** están en `figuras.typ`. Por ejemplo, `bandera-largo` cambia el tamaño de la gráfica D.

### 2. Revisar en tu computadora (opcional, recomendado)

Instala Typst una sola vez:

```powershell
winget install --id Typst.Typst
```

Compila el PDF:

```powershell
typst compile cuestionario_himno_nacional.typ
```

También puedes dejarlo regenerándose solo cada vez que guardes:

```powershell
typst watch cuestionario_himno_nacional.typ
```

### 3. Subir los cambios

Primero trae lo último del repositorio, incluido el PDF que actualiza el Action:

```powershell
git pull
```

Después sube tu cambio:

```powershell
git add .
git commit -m "Describe aquí el cambio"
git push
```

### 4. Publicación automática

Al hacer `git push` a la rama `main`, el GitHub Action **Compilar PDF y publicar en GitHub Pages** hace lo siguiente:

1. Instala Typst.
2. Compila el código de `cuestionario_himno_nacional.typ`.
3. Si el PDF cambió, lo guarda en el repositorio con un commit automático, `Actualizar PDF [skip ci]`, hecho por `github-actions[bot]`.
4. Publica la página en GitHub Pages.

Tarda alrededor de un minuto. Después del commit automático, haz `git pull` antes de tu siguiente cambio, para traer el PDF nuevo y evitar conflictos. El avance se ve en la pestaña **Actions** del repositorio. Si aparece una ❌, abre la ejecución para ver el error. Casi siempre es un error de sintaxis en el `.typ`, y se reproduce igual al compilar en tu computadora.

Para volver a publicar sin hacer cambios, entra a **Actions → Publicar en GitHub Pages → Run workflow**.

## Notas

- Nunca subas el archivo `.env`; ya está excluido en `.gitignore`.
- La versión de Typst que usa GitHub está fijada en `.github/workflows/pages.yml` (`TYPST_VERSION`). Si actualizas Typst en tu computadora, cambia también ese valor.
