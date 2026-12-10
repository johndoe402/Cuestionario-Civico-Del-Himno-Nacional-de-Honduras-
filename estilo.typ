#let azul = rgb("#0b4f9c")


#let plantilla(documento) = {
  set document(title: "Cuestionario Cívico del Himno Nacional de Honduras")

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

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set align(center)
    set text(size: 21pt, fill: azul)
    block(below: 1.8em, it.body)
  }

  show heading.where(level: 2): it => {
    set text(size: 15pt, fill: azul)
    block(above: 2.4em, below: 1.4em, it.body)
  }

  show heading.where(level: 3): it => {
    set text(size: 12.5pt)
    block(above: 1.4em, below: 0.6em, it.body)
  }

  show outline.entry.where(level: 1): it => {
    v(1.2em, weak: true)
    strong(text(fill: azul, it))
  }

  documento
}


#let portada(titulo, subtitulo, lema, autor) = align(center + horizon)[
  #text(size: 26pt, weight: "bold", fill: azul)[#titulo]
  #v(0.3em)
  #text(size: 16pt)[#subtitulo]
  #v(0.8em)
  #text(size: 12pt, style: "italic")[#lema]
  #v(2.5em)
  #text(size: 12pt)[#autor]
]


#let subtitulo(texto) = {
  v(-1.2em)
  align(center, text(size: 12pt, texto))
  v(1em)
}


#let qa(numero, pregunta, respuesta) = block(breakable: true, below: 1.9em)[
  #text(weight: "bold")[#numero. #pregunta]
  #v(0.6em, weak: true)
  #grid(columns: (2em, 1fr), [*R.*], respuesta)
]


#let lista(..incisos) = grid(
  columns: (2.2em, 1fr),
  row-gutter: 0.95em,
  ..incisos.pos(),
)


#let nota(contenido) = block(
  fill: luma(245),
  inset: 10pt,
  radius: 3pt,
  below: 1em,
  contenido,
)


#let grafica(titulo, figura, separacion: 1.6em) = block(breakable: false, below: separacion)[
  #heading(level: 3, titulo)
  #v(0.6em, weak: true)
  #grid(columns: (1fr,), align: center, figura)
]


#let estrofa(titulo, letra) = block(breakable: false, below: 1.4em)[
  #align(center, text(weight: "bold", fill: azul)[#titulo])
  #v(0.3em)
  #align(center, letra)
]


#let rotulo-azul(texto) = text(weight: "bold", fill: azul)[#texto]


#let explicacion(titulo, letra, argumento, cuerpo) = {
  heading(level: 2, titulo)

  block(
    breakable: false,
    width: 100%,
    fill: azul.lighten(92%),
    inset: (x: 14pt, y: 12pt),
    radius: 3pt,
    below: 1.4em,
    align(center, text(style: "italic", letra)),
  )

  block(below: 1.1em)[#rotulo-azul[Argumento.] #argumento]
  [#rotulo-azul[Explicación.] #cuerpo]
}
