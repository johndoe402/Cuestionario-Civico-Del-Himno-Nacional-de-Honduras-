#let azul = rgb("#0b4f9c")

#let titulo-documento = "Cuestionario Cívico del Himno de Honduras: 100 respuestas"

#let descripcion-documento = (
  "Las 100 preguntas y respuestas del Cuestionario Cívico del Himno Nacional de Honduras, "
    + "con la letra, la explicación de cada estrofa y PDF gratis."
)


#let segun-formato(web: none, impreso: none) = context {
  if target() == "html" { web() } else { impreso() }
}

#let etiqueta-html(nombre, clase: none, contenido) = {
  let atributos = if clase == none { (:) } else { (class: clase) }
  html.elem(nombre, attrs: atributos, contenido)
}

#let marco(figura, descripcion) = segun-formato(
  web: () => html.elem(
    "div",
    attrs: (class: "figura", role: "img", aria-label: descripcion),
    html.frame(figura),
  ),
  impreso: () => figura,
)


#let plantilla(documento) = {
  set document(
    title: titulo-documento,
    description: descripcion-documento,
    keywords: (
      "cuestionario cívico",
      "himno nacional de honduras",
      "preguntas y respuestas",
      "bandera nacional",
      "escudo nacional",
    ),
  )

  set page(
    paper: "us-letter",
    margin: (x: 2.5cm, top: 2.5cm, bottom: 2.8cm),
    numbering: "1",
    footer: context {
      set text(size: 10pt, fill: luma(90))
      [Cuestionario Cívico #h(1fr) #counter(page).display()]
    },
  )

  set text(lang: "es", size: 12.5pt)
  set par(justify: true, leading: 0.85em, spacing: 1.3em)

  show heading.where(level: 1): it => segun-formato(
    web: () => it,
    impreso: () => {
      pagebreak(weak: true)
      set align(center)
      set text(size: 21pt, fill: azul)
      block(below: 1.8em, it.body)
    },
  )

  show heading.where(level: 2): it => segun-formato(
    web: () => it,
    impreso: () => {
      set text(size: 15pt, fill: azul)
      block(above: 2.4em, below: 1.4em, it.body)
    },
  )

  show heading.where(level: 3): it => segun-formato(
    web: () => it,
    impreso: () => {
      set text(size: 12.5pt)
      block(above: 1.4em, below: 0.6em, it.body)
    },
  )

  show terms.item: it => segun-formato(
    web: () => it,
    impreso: () => block(below: 0.75em, par(hanging-indent: 1.5em)[
      #text(weight: "bold", fill: azul, it.term): #it.description
    ]),
  )

  show outline.entry.where(level: 1): it => segun-formato(
    web: () => it,
    impreso: () => {
      v(1.2em, weak: true)
      strong(text(fill: azul, it))
    },
  )

  documento
}


#let portada(titulo, subtitulo, lema, autor) = segun-formato(
  web: () => etiqueta-html("header", clase: "portada", {
    etiqueta-html("h1")[#titulo #subtitulo]
    etiqueta-html("p", clase: "lema", lema)
    etiqueta-html("p", clase: "autor", autor)
    html.elem(
      "a",
      attrs: (class: "boton", href: "cuestionario_himno_nacional.pdf", download: ""),
    )[Descargar PDF (377 KB)]
  }),
  impreso: () => align(center + horizon)[
    #text(size: 26pt, weight: "bold", fill: azul)[#titulo]
    #v(0.3em)
    #text(size: 16pt)[#subtitulo]
    #v(0.8em)
    #text(size: 12pt, style: "italic")[#lema]
    #v(2.5em)
    #text(size: 12pt)[#autor]
  ],
)


#let subtitulo(texto) = segun-formato(
  web: () => etiqueta-html("p", clase: "subtitulo", texto),
  impreso: () => {
    v(-1.2em)
    align(center, text(size: 12pt, texto))
    v(1em)
  },
)


#let qa(numero, pregunta, respuesta) = segun-formato(
  web: () => html.elem("section", attrs: (class: "pregunta", id: "pregunta-" + str(numero)), {
    etiqueta-html("h4")[#numero. #pregunta]
    etiqueta-html("div", clase: "respuesta", respuesta)
  }),
  impreso: () => block(breakable: true, below: 1.9em)[
    #metadata(numero)#label("pregunta-" + str(numero))
    #text(weight: "bold")[#numero. #pregunta]
    #v(0.6em, weak: true)
    #grid(columns: (2em, 1fr), [*R.*], respuesta)
  ],
)


#let lista(..incisos) = segun-formato(
  web: () => etiqueta-html(
    "ul",
    clase: "incisos",
    incisos.pos().chunks(2).map(((letra, texto)) => etiqueta-html("li")[*#letra* #texto]).join(),
  ),
  impreso: () => grid(
    columns: (2.2em, 1fr),
    row-gutter: 0.95em,
    ..incisos.pos(),
  ),
)


#let nota(contenido) = segun-formato(
  web: () => etiqueta-html("div", clase: "nota", contenido),
  impreso: () => block(
    fill: luma(245),
    inset: 10pt,
    radius: 3pt,
    below: 1em,
    contenido,
  ),
)


#let grafica(titulo, figura, separacion: 1.6em) = segun-formato(
  web: () => {
    heading(level: 3, titulo)
    figura
  },
  impreso: () => block(breakable: false, below: separacion)[
    #heading(level: 3, titulo)
    #v(0.6em, weak: true)
    #grid(columns: (1fr,), align: center, figura)
  ],
)


#let estrofa(titulo, letra) = segun-formato(
  web: () => etiqueta-html("div", clase: "estrofa", {
    etiqueta-html("h4", titulo)
    letra
  }),
  impreso: () => block(breakable: false, below: 1.4em)[
    #align(center, text(weight: "bold", fill: azul)[#titulo])
    #v(0.3em)
    #align(center, letra)
  ],
)


#let estrofas(..lista-de-estrofas) = segun-formato(
  web: () => etiqueta-html("div", clase: "estrofas", lista-de-estrofas.pos().join()),
  impreso: () => columns(2, gutter: 1.5em, lista-de-estrofas.pos().join()),
)


#let refran = segun-formato(
  web: () => etiqueta-html("p", clase: "refran")[Tu bandera, etc., etc.],
  impreso: () => align(center, text(style: "italic", size: 11pt)[Tu bandera, etc., etc.]),
)


#let autores-himno(contenido) = segun-formato(
  web: () => etiqueta-html("p", clase: "autores", contenido),
  impreso: () => {
    align(center, contenido)
    v(1.5em)
  },
)


#let rotulo-azul(texto) = segun-formato(
  web: () => strong(texto),
  impreso: () => text(weight: "bold", fill: azul)[#texto],
)


#let explicacion(titulo, id, letra, argumento, cuerpo) = {
  [#heading(level: 2, titulo)#label(id)]

  segun-formato(
    web: () => etiqueta-html("div", clase: "letra", etiqueta-html("p", letra)),
    impreso: () => block(
      breakable: false,
      width: 100%,
      fill: azul.lighten(92%),
      inset: (x: 14pt, y: 12pt),
      radius: 3pt,
      below: 1.4em,
      align(center, text(style: "italic", letra)),
    ),
  )

  segun-formato(
    web: () => etiqueta-html("p")[#rotulo-azul[Argumento.] #argumento],
    impreso: () => block(below: 1.1em)[#rotulo-azul[Argumento.] #argumento],
  )

  [#rotulo-azul[Explicación.] #cuerpo]
}


#let centrado(contenido) = segun-formato(
  web: () => etiqueta-html("div", clase: "centrado", contenido),
  impreso: () => align(center, contenido),
)


#let pregunta(numero, texto) = segun-formato(
  web: () => link("#pregunta-" + str(numero), texto),
  impreso: () => link(label("pregunta-" + str(numero)), text(fill: azul, texto)),
)


#let ver(contenido) = segun-formato(
  web: () => etiqueta-html("p", clase: "ver")[Ver también: #contenido],
  impreso: () => {
    show link: set text(fill: azul)
    text(size: 10.5pt, style: "italic")[Ver también: #contenido]
  },
)


#let contenido(..secciones) = segun-formato(
  web: () => html.elem("details", attrs: (id: "contenido", class: "contenido"), {
    html.elem("summary")[Contenido]
    etiqueta-html("div", clase: "panel", {
      outline(title: none)
      html.elem("details", attrs: (class: "indice-preguntas"), {
        html.elem("summary")[Ir a una pregunta]
        for (letra, desde, hasta) in secciones.pos() {
          etiqueta-html("p", clase: "grupo-titulo")[Sección #letra (#desde–#hasta)]
          etiqueta-html("div", clase: "grupo", {
            for numero in range(desde, hasta + 1) {
              html.elem("a", attrs: (href: "#pregunta-" + str(numero)), str(numero))
            }
          })
        }
      })
    })
  }),
  impreso: () => outline(title: [Contenido], indent: 1.5em),
)



#let boton-arriba = segun-formato(
  web: () => html.elem(
    "a",
    attrs: (class: "arriba", href: "#contenido", aria-label: "Volver al contenido"),
  )[↑],
  impreso: () => none,
)



#let meses = (
  "enero", "febrero", "marzo", "abril", "mayo", "junio",
  "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre",
)

#let fecha-actualizacion = {
  let hoy = datetime.today()
  [#hoy.day() de #meses.at(hoy.month() - 1) de #hoy.year()]
}


#let retrato(archivo, nombre, fechas) = segun-formato(
  web: () => html.elem("figure", attrs: (class: "retrato"), {
    html.elem("img", attrs: (
      src: archivo,
      alt: "Retrato de " + nombre,
      width: "258",
      height: "322",
      loading: "lazy",
    ))
    html.elem("figcaption")[#nombre #linebreak() #fechas]
  }),
  impreso: () => align(center, block(below: 1.4em, {
    image(archivo, width: 4.2cm)
    v(0.4em)
    text(size: 10.5pt, style: "italic")[#nombre (#fechas)]
  })),
)
