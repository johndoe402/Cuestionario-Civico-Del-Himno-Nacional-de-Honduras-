const PANTALLA_ANCHA = matchMedia("(min-width: 82rem)");
const MARGEN_SUPERIOR = 120;

function iniciarContenido(contenido: HTMLDetailsElement): void {
  const ajustarContenido = (): void => {
    contenido.open = PANTALLA_ANCHA.matches;
  };

  const cerrarMenu = (): void => {
    if (!PANTALLA_ANCHA.matches) contenido.open = false;
  };

  ajustarContenido();
  PANTALLA_ANCHA.addEventListener("change", ajustarContenido);

  const indice = contenido.querySelector<HTMLDetailsElement>(".indice-preguntas");
  if (indice && !PANTALLA_ANCHA.matches) indice.open = true;

  contenido.addEventListener("click", (evento: MouseEvent) => {
    if (evento.target instanceof Element && evento.target.closest("a")) cerrarMenu();
  });

  document.addEventListener("click", (evento: MouseEvent) => {
    if (evento.target instanceof Node && !contenido.contains(evento.target)) cerrarMenu();
  });

  document.addEventListener("keydown", (evento: KeyboardEvent) => {
    if (evento.key === "Escape") cerrarMenu();
  });

  marcarSeccionActiva(contenido);
}

function marcarSeccionActiva(contenido: HTMLDetailsElement): void {
  const enlaces = [...contenido.querySelectorAll<HTMLAnchorElement>('nav[role="doc-toc"] a')];
  const secciones = enlaces
    .map((enlace) => document.getElementById(decodeURIComponent(enlace.hash.slice(1))))
    .filter((seccion): seccion is HTMLElement => seccion !== null);

  if (secciones.length === 0) return;

  const actualizar = (): void => {
    let actual = secciones[0];
    for (const seccion of secciones) {
      if (seccion.getBoundingClientRect().top < MARGEN_SUPERIOR) actual = seccion;
    }
    for (const enlace of enlaces) {
      enlace.classList.toggle("activo", enlace.hash === "#" + actual.id);
    }
  };

  let pendiente = false;
  addEventListener("scroll", () => {
    if (pendiente) return;
    pendiente = true;
    requestAnimationFrame(() => {
      actualizar();
      pendiente = false;
    });
  }, { passive: true });

  actualizar();
}

const contenido = document.getElementById("contenido");
if (contenido instanceof HTMLDetailsElement) iniciarContenido(contenido);
