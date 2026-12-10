const contenido = document.getElementById("contenido");
const pantallaAncha = matchMedia("(min-width: 82rem)");

function ajustarContenido() {
  contenido.open = pantallaAncha.matches;
}

ajustarContenido();
pantallaAncha.addEventListener("change", ajustarContenido);

contenido.addEventListener("click", (evento) => {
  if (evento.target.closest("a") && !pantallaAncha.matches) {
    contenido.open = false;
  }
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
