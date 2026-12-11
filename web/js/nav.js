const contenido = document.getElementById("contenido");
const pantallaAncha = matchMedia("(min-width: 82rem)");

function ajustarContenido() {
  contenido.open = pantallaAncha.matches;
}

ajustarContenido();
pantallaAncha.addEventListener("change", ajustarContenido);

if (!pantallaAncha.matches) {
  contenido.querySelector(".indice-preguntas").open = true;
}

function cerrarMenu() {
  if (!pantallaAncha.matches) contenido.open = false;
}

contenido.addEventListener("click", (evento) => {
  if (evento.target.closest("a")) cerrarMenu();
});

document.addEventListener("click", (evento) => {
  if (!contenido.contains(evento.target)) cerrarMenu();
});

document.addEventListener("keydown", (evento) => {
  if (evento.key === "Escape") cerrarMenu();
});

const enlaces = [...contenido.querySelectorAll('nav[role="doc-toc"] a')];
const secciones = enlaces
  .map((enlace) => document.getElementById(decodeURIComponent(enlace.hash.slice(1))))
  .filter(Boolean);

function marcarSeccionActual() {
  let actual = secciones[0];
  for (const seccion of secciones) {
    if (seccion.getBoundingClientRect().top < 120) actual = seccion;
  }
  for (const enlace of enlaces) {
    enlace.classList.toggle("activo", enlace.hash === "#" + actual.id);
  }
}

let pendiente = false;
addEventListener("scroll", () => {
  if (pendiente) return;
  pendiente = true;
  requestAnimationFrame(() => {
    marcarSeccionActual();
    pendiente = false;
  });
});
marcarSeccionActual();
