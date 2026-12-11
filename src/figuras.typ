#import "estilo.typ": azul, marco


#let flecha(a, b, color: azul) = {
  let (x1, y1) = a
  let (x2, y2) = b
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (h, w) = (0.3, 0.13)
  let (bx, by) = (x2 - ux * h, y2 - uy * h)
  place(line(start: (x1 * 1cm, y1 * 1cm), end: (bx * 1cm, by * 1cm), stroke: 1.3pt + color))
  place(polygon(
    fill: color,
    (x2 * 1cm, y2 * 1cm),
    ((bx - uy * w) * 1cm, (by + ux * w) * 1cm),
    ((bx + uy * w) * 1cm, (by - ux * w) * 1cm),
  ))
}

#let etiqueta(x, y, t) = place(
  dx: x * 1cm - 0.25cm,
  dy: y * 1cm - 0.25cm,
  box(width: 0.5cm, height: 0.5cm, align(center + horizon, text(weight: "bold", size: 12pt)[#t])),
)

#let compas-cuatro-cuartos = box(width: 5.6cm, height: 5.4cm, {
  let arriba = (2.8, 0.6)
  let abajo = (2.8, 4.6)
  let izq = (0.7, 2.9)
  let der = (4.9, 2.9)
  place(dx: 2.8cm - 0.08cm, dy: 0.6cm - 0.08cm, circle(radius: 0.08cm, fill: azul))
  flecha(arriba, abajo)
  flecha(abajo, izq)
  flecha(izq, der)
  flecha(der, arriba)
  etiqueta(2.8, 5.0, "1")
  etiqueta(0.25, 2.9, "2")
  etiqueta(5.35, 2.9, "3")
  etiqueta(2.8, 0.15, "4")
})


#let estrella(cx, cy, r, color: azul) = place(polygon(
  fill: color,
  ..range(10).map(i => {
    let ang = -90deg + i * 36deg
    let rr = if calc.even(i) { r } else { r * 0.382 }
    (cx + rr * calc.cos(ang), cy + rr * calc.sin(ang))
  }),
))

#let bandera-largo = 4.4cm
#let bandera-franja = bandera-largo / 6
#let bandera-borde = 0.6pt + azul

#let franja-blanca(y0) = {
  let (L, f) = (bandera-largo, bandera-franja)
  let (cx, cy) = (L / 2, y0 + f / 2)
  let (dx, dy) = (0.36cm, 0.19cm)
  let r = 0.085cm
  estrella(cx, cy, r)
  estrella(cx - dx, cy - dy, r)
  estrella(cx + dx, cy - dy, r)
  estrella(cx - dx, cy + dy, r)
  estrella(cx + dx, cy + dy, r)
}

#let bandera-fase(n) = {
  let (L, f) = (bandera-largo, bandera-franja)
  if n == 0 {
    box(width: L, height: 3 * f, {
      place(dy: 0 * f, rect(width: L, height: f, fill: azul))
      place(dy: 2 * f, rect(width: L, height: f, fill: azul))
      franja-blanca(f)
      place(rect(width: L, height: 3 * f, stroke: bandera-borde))
    })
  } else if n == 1 {
    box(width: L, height: 2 * f, {
      place(dy: f, rect(width: L, height: f, fill: azul))
      franja-blanca(0cm)
      place(rect(width: L, height: 2 * f, stroke: bandera-borde))
    })
  } else if n == 2 {
    box(width: L, height: f, rect(width: L, height: f, fill: azul))
  } else if n == 3 {
    let w = L / 2
    box(width: w, height: f, {
      place(rect(width: w, height: f, fill: azul))
      place(polygon(fill: white, stroke: bandera-borde, (w - f, 0cm), (w, 0cm), (w, f)))
      place(rect(width: w, height: f, stroke: bandera-borde))
    })
  } else {
    box(width: f, height: f, place(polygon(fill: azul, (0cm, 0cm), (f, 0cm), (0cm, f))))
  }
}

#let fase(n, nombre) = stack(
  dir: ttb,
  spacing: 0.35em,
  bandera-fase(n),
  text(size: 11pt)[#nombre],
)


#let grafica-doblado = grid(
  align: center,
  row-gutter: 0.9em,
  fase(0)[Bandera Nacional],
  fase(1)[Primera Fase],
  fase(2)[Segunda Fase],
  fase(3)[Tercera Fase],
  fase(4)[Fase Final],
)


#let figura-confeccion = {
  let (L, H) = (8cm, 4cm)
  let f = H / 3
  let m = 0.5cm
  let r = 0.2cm
  let fina = 0.5pt + azul
  let punteada = (paint: azul, thickness: 0.6pt, dash: "dashed")
  let guia = (paint: luma(110), thickness: 0.45pt, dash: "dotted")
  let seg(a, b, s) = place(line(
    start: (m + a.at(0), m + a.at(1)),
    end: (m + b.at(0), m + b.at(1)),
    stroke: s,
  ))
  let rotulo(x, y, t) = place(
    dx: m + x - 0.25cm,
    dy: m + y - 0.25cm,
    box(width: 0.5cm, height: 0.5cm, align(center + horizon, text(size: 8.5pt)[#t])),
  )
  let (x1, x2) = (L / 3 + r, 2 * L / 3 - r)
  let (y1, y2) = (f + 0.3 * f, 2 * f - 0.3 * f)
  box(width: L + 2 * m, height: H + 2 * m, {
    place(dx: m, dy: m, rect(width: L, height: f, fill: azul.lighten(80%)))
    place(dx: m, dy: m + 2 * f, rect(width: L, height: f, fill: azul.lighten(80%)))
    seg((0cm, f), (L, f), fina)
    seg((0cm, 2 * f), (L, 2 * f), fina)
    place(dx: m, dy: m, rect(width: L, height: H, stroke: 0.8pt + azul))
    seg((L / 3, 0cm), (L / 3, H), punteada)
    seg((2 * L / 3, 0cm), (2 * L / 3, H), punteada)
    seg((x1, f), (x1, 2 * f), guia)
    seg((x2, f), (x2, 2 * f), guia)
    seg((x1, y1), (x2, y2), guia)
    seg((x2, y1), (x1, y2), guia)
    for (x, y) in ((x1, y1), (x2, y1), (x1, y2), (x2, y2), (L / 2, H / 2)) {
      estrella(m + x, m + y, r)
    }
    rotulo(-0.3cm, -0.3cm, [A])
    rotulo(L + 0.3cm, -0.3cm, [B])
    rotulo(-0.3cm, H + 0.3cm, [C])
    rotulo(L + 0.3cm, H + 0.3cm, [D])
    rotulo(L / 3, -0.3cm, emph[e])
    rotulo(L / 3, H + 0.3cm, emph[f])
    rotulo(2 * L / 3, -0.3cm, emph[g])
    rotulo(2 * L / 3, H + 0.3cm, emph[h])
    rotulo(x1 + 0.22cm, f + 0.2cm, emph[i])
    rotulo(x1 + 0.22cm, 2 * f - 0.2cm, emph[j])
    rotulo(x2 - 0.22cm, f + 0.2cm, emph[k])
    rotulo(x2 - 0.22cm, 2 * f - 0.2cm, emph[l])
    rotulo(x1 - 0.45cm, y1, emph[o])
    rotulo(x2 + 0.45cm, y1, emph[n])
    rotulo(x1 - 0.45cm, y2, emph[m])
    rotulo(x2 + 0.45cm, y2, emph[p])
  })
}


#let compas-cuatro-cuartos = marco(
  compas-cuatro-cuartos,
  "Cómo marcar el compás de cuatro cuartos del Himno Nacional: 1 abajo, 2 a la izquierda, 3 a la derecha y 4 arriba",
)
#let grafica-doblado = marco(
  grafica-doblado,
  "Cómo doblar la Bandera Nacional de Honduras: bandera extendida, primera, segunda y tercera fase, y fase final",
)
#let figura-confeccion = marco(
  figura-confeccion,
  "Cómo confeccionar la Bandera Nacional de Honduras: rectángulo ABCD con los quiebres ef y gh, el cuadrilongo onmp y la posición de las cinco estrellas",
)
