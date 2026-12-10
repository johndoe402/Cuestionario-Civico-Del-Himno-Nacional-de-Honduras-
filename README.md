# Cuestionario Cívico del Himno Nacional de Honduras

Transcripción en [Typst](https://typst.app) del *Cuestionario Cívico del Himno Nacional de Honduras* (Francisco Arístides Medina M.). Incluye:

- Las preguntas y respuestas (secciones A a F).
- Las gráficas para doblar y confeccionar la Bandera Nacional.
- La letra del Himno Nacional.
- El argumento y la explicación de cada estrofa.

**Ver en línea:** https://gau5ss.github.io/Cuestionario-C-vico-Del-Himno-Nacional-de-Honduras-/

## Estructura del repositorio

| Archivo | Para qué sirve |
| --- | --- |
| `cuestionario_himno_nacional.typ` | El documento completo: aquí se hacen todos los cambios. |
| `web/index.html` | La página de GitHub Pages que muestra el PDF y el botón de descarga. |
| `.github/workflows/pages.yml` | Compila el PDF y publica la página cada vez que se sube un cambio. |

El PDF **no se guarda en el repositorio**: GitHub lo genera automáticamente a partir del archivo `.typ`.

## Cómo actualizar el documento

### 1. Editar el archivo `.typ`

Abre `cuestionario_himno_nacional.typ` y haz el cambio. Algunas guías:

- **Pregunta nueva o corregida:** cada pregunta usa la función `qa`:

  ```typst
  #qa(101)[¿Pregunta?][Respuesta.]
  ```

- **Lista con incisos** (a., b., c., …): usa `#lista(...)` igual que en la pregunta 75.
- **Nueva sección** (aparece sola en el índice):
  - `= Título` crea un capítulo y empieza en una página nueva.
  - `== Título` crea una sección.
  - `=== Título` crea una subsección.
- **Letra del himno:** está en las variables `letra-coro` y de `letra-1` a `letra-7`. Si cambias una, se actualiza tanto en el himno como en su explicación.
- **Tamaño de letra y espaciado:** están al inicio del archivo, en `#set text(...)` y `#set par(...)`.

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

```powershell
git add .
git commit -m "Describe aquí el cambio"
git push
```

### 4. Publicación automática

Al hacer `git push` a la rama `main`, GitHub Actions hace lo siguiente:

1. Instala Typst.
2. Compila `cuestionario_himno_nacional.pdf`.
3. Publica la página en GitHub Pages.

Tarda alrededor de un minuto. El avance se ve en la pestaña **Actions** del repositorio. Si aparece una ❌, abre la ejecución para ver el error. Casi siempre es un error de sintaxis en el `.typ`, y se reproduce igual al compilar en tu computadora.

Para volver a publicar sin hacer cambios, entra a **Actions → Publicar en GitHub Pages → Run workflow**.

## Notas

- Nunca subas el archivo `.env`; ya está excluido en `.gitignore`.
- La versión de Typst que usa GitHub está fijada en `.github/workflows/pages.yml` (`TYPST_VERSION`). Si actualizas Typst en tu computadora, cambia también ese valor.
