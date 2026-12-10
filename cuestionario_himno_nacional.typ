// Cuestionario Cívico del Himno Nacional de Honduras
// Transcripción en Typst — Francisco Arístides Medina M.

#set document(title: "Cuestionario Cívico del Himno Nacional de Honduras")
#set page(
  paper: "us-letter",
  margin: (x: 2.5cm, top: 2.5cm, bottom: 2.8cm),
  numbering: "1",
  footer: context {
    set text(size: 10pt, fill: luma(90))
    [Cuestionario Cívico #h(1fr) #counter(page).display()]
  },
)
#set text(lang: "es", size: 12.5pt)
#set par(justify: true, leading: 0.85em, spacing: 1.3em)

#let azul = rgb("#0b4f9c")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set align(center)
  set text(size: 21pt, fill: azul)
  block(below: 1.8em, it.body)
}
#show heading.where(level: 2): it => {
  set text(size: 15pt, fill: azul)
  block(above: 2.4em, below: 1.4em, it.body)
}
#show heading.where(level: 3): it => {
  set text(size: 12.5pt)
  block(above: 1.4em, below: 0.6em, it.body)
}

// Índice
#show outline.entry.where(level: 1): it => {
  v(1.2em, weak: true)
  strong(text(fill: azul, it))
}

// Pregunta y respuesta
#let qa(n, q, a) = block(breakable: true, below: 1.9em)[
  #text(weight: "bold")[#n. #q]
  #v(0.6em, weak: true)
  #grid(columns: (2em, 1fr), [*R.*], a)
]

// Lista con etiquetas literales (a., b., ll., ñ., …)
#let lista(..items) = grid(
  columns: (2.2em, 1fr),
  row-gutter: 0.95em,
  ..items.pos(),
)

// Flecha recta de a → b (coordenadas en cm)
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

// Etiqueta centrada en (x, y) cm
#let etiqueta(x, y, t) = place(
  dx: x * 1cm - 0.25cm,
  dy: y * 1cm - 0.25cm,
  box(width: 0.5cm, height: 0.5cm, align(center + horizon, text(weight: "bold", size: 12pt)[#t])),
)

// Diagrama del compás de cuatro cuartos
#let compas-cuatro-cuartos = box(width: 5.6cm, height: 5.4cm, {
  let arriba = (2.8, 0.6)
  let abajo = (2.8, 4.6)
  let izq = (0.7, 2.9)
  let der = (4.9, 2.9)
  place(dx: 2.8cm - 0.08cm, dy: 0.6cm - 0.08cm, circle(radius: 0.08cm, fill: azul))
  flecha(arriba, abajo)   // 1: hacia abajo
  flecha(abajo, izq)      // 2: hacia la izquierda
  flecha(izq, der)        // 3: hacia la derecha
  flecha(der, arriba)     // 4: hacia arriba
  etiqueta(2.8, 5.0, "1")
  etiqueta(0.25, 2.9, "2")
  etiqueta(5.35, 2.9, "3")
  etiqueta(2.8, 0.15, "4")
})

// Estrofa del himno
#let estrofa(titulo, cuerpo) = block(breakable: false, below: 1.4em)[
  #align(center, text(weight: "bold", fill: azul)[#titulo])
  #v(0.3em)
  #align(center, cuerpo)
]

// ─────────────────────────── Portada ───────────────────────────
#align(center + horizon)[
  #text(size: 26pt, weight: "bold", fill: azul)[Cuestionario Cívico]
  #v(0.3em)
  #text(size: 16pt)[del Himno Nacional de Honduras]
  #v(0.8em)
  #text(size: 12pt, style: "italic")[Breves preguntas y respuestas]
  #v(2.5em)
  #text(size: 12pt)[Francisco Arístides Medina M.]
]

// ─────────────────────────── Índice ───────────────────────────
#outline(title: [Contenido], indent: 1.5em)

// ────────────────────────── Cuestionario ─────────────────────────
= Cuestionario Cívico
#v(-1.2em)
#align(center, text(size: 12pt)[Breves preguntas y respuestas])
#v(1em)

== A. Del himno nacional, su historia y otros datos

#qa(1)[¿Qué es nuestro Himno Nacional?][Es el canto oficial de todos los hondureños y nos expresa un sentimiento colectivo de amor, gratitud, lealtad y respeto en aras de los más caros intereses nacionales.]

#qa(2)[¿Cómo está compuesto el Himno Nacional literalmente?][Literalmente está compuesto de ocho estrofas incluyendo el coro y cada estrofa está formada por ocho versos decasílabos, siendo en su total 64 versos.]

#qa(3)[¿Dónde lleva el acento métrico cada verso del Himno Nacional?][
  En la tercera, sexta y novena sílaba por ejemplo:
  #v(0.4em)
  #align(center, table(
    columns: 10,
    stroke: none,
    align: center,
    inset: (x: 5pt, y: 3pt),
    [Tu], [ban], [*de*], [ra es], [un], [*lam*], [po], [de], [*cie*], [lo],
    [1], [2], [*3*], [4], [5], [*6*], [7], [8], [*9*], [10],
  ))
  #align(center, text(size: 11pt)[(4: sinalefa)])
]

#qa(4)[¿Cómo está compuesto el Himno Nacional musicalmente?][Musicalmente consta de 7 estrofas llamadas solos y el coro que se repite al final de cada estrofa.]

#qa(5)[¿Con qué ritmo debe cantarse el Himno Nacional?][Debe cantarse con ritmo de marcha en compás de cuatro cuartos especialmente el coro y en una forma moderada y pasiva los solos.]

#qa(6)[¿En qué tonalidad debe hacerse la entonación del Himno Nacional?][En la tonalidad de Si bemol Mayor, ya que es la tonalidad que ofrece mayor comodidad para el registro vocal de los niños.]

#qa(7)[¿Cómo se le llama al movimiento musical del coro?][Se le llama ALLEGRO que quiere decir alegre, airoso, marcial y expresivo.]

#qa(8)[¿Cómo se le llama al movimiento musical del solo?][Se le llama ANDANTE y quiere decir lento, pasivo, moderado y triste.]

#qa(9)[¿En qué tiempo del compás se empieza a cantar el Himno Nacional?][Al cuarto tiempo del compás.]

#qa(10)[¿Quién es el autor de la letra de nuestro Himno Nacional?][Es el poeta Augusto Constancio Coello Estévez, nacido en la ciudad de Tegucigalpa un 1º de septiembre de 1883 y falleció en la ciudad de San Salvador el 8 de septiembre de 1941.]

#qa(11)[¿Quién es el autor de la música del Himno Nacional?][Es el maestro Carlos Hartling, nacido un 2 de septiembre de 1869 en el pequeño poblado de Schlotheim, Erfurt; capital del estado de Turingia, Alemania Federal y falleció en la ciudad de Santa Tecla, El Salvador un 13 de agosto de 1920.]

#qa(12)[¿Quién es el autor del argumento y explicación del Himno Nacional?][Es el Licenciado Gualberto Cantarero Palacios nacido en la aldea de San Jerónimo, municipio de Jesús de Otoro, departamento de Intibucá.]

#qa(13)[¿Qué himnos se cantaban antes de que se oficializara el Himno Nacional?][Se cantaban varios himnos entre los siguientes: "La Granadera" del Dr. Rómulo E. Durón, "Himno Marcial" de José Antonio Domínguez, "Una Salva Hondureños" de autor desconocido, "Himno Nacional" del poeta Valentín Durón, "Himno Hondureño" de Félix A. Tejeda, etc.]

#qa(14)[¿Qué nos relata nuestro Himno Nacional históricamente?][Dentro del orden cronológico nos relata la historia de nuestra patria, desde el período precolombino-descubrimiento-conquista-colonización y la proclamación de independencia de 1821.]

#qa(15)[¿Dónde se cantó por primera vez nuestro Himno Nacional?][En Tegucigalpa, se cantó por primera vez en la escuela "Guadalupe Reyes" un 15 de Septiembre de 1904. En Comayagüela se cantó por primera vez en la escuela de niñas hoy República de Argentina dirigida en aquella ocasión por la profesora Mercedes Valle de Zúniga.]

#qa(16)[¿Con qué objeto se cantó nuevamente en el puerto de Amapala en el año de 1907?][Con motivo de reunirse en ese lugar los presidentes centroamericanos, quedando desde entonces en uso para las recepciones y demás actos oficiales.]

#qa(17)[¿Oficialmente dónde se cantó por primera vez nuestro Himno Nacional?][Oficialmente se cantó por primera vez en la Escuela Normal de Señoritas de Comayagüela, con la solemnidad de un Himno Nacional legalmente reconocido.]

#qa(18)[¿Quién fue don Miguel R. Dávila?][Fue el Presidente de la República que sancionó el 5 de abril de 1910 el decreto No. 115 por medio del cual se abría el concurso para escribir la letra y la música del Himno Nacional.]

#qa(19)[¿A iniciativa de qué diputados se emitió el decreto No. 115 del 5 de abril de 1910 y de qué se trata?][A iniciativa de los diputados Abogado Rómulo E. Durón y el Doctor Ramón Valladares, el Congreso Nacional emitió el decreto No. 115 con él se abría el concurso sobre la letra y la música del Himno Nacional. El cual fue declarado desierto por el jurado respectivo en el año de 1912 en virtud de que ninguno de los diez trabajos presentados reunía los requisitos exigidos.]

#qa(20)[¿Qué simboliza nuestro Himno Nacional?][Simboliza el alma de la Patria y expresa el júbilo impetuoso, el encendido entusiasmo y el amor sacrosanto de sus hijos.]

#qa(21)[¿Qué presidente dio vida oficial a nuestro Himno Nacional?][El doctor Alberto Membreño en el año de 1915 mediante resolución en consejo de ministros.]

#qa(22)[¿Qué decreto emitió el Poder Ejecutivo para declarar oficial nuestro Himno Nacional?][El Poder Ejecutivo constituido por el Presidente de la República, doctor don Alberto Membreño en Consejo de Ministros emitió el decreto No. 42 del 13 de noviembre de 1915.]

#qa(23)[¿Por qué órgano fue publicado el decreto No. 42 del Poder Ejecutivo?][Fue publicado por el diario oficial "La Gaceta" correspondiente al Nº 4529 del 15 de enero de 1916.]

#qa(24)[¿Por qué decreto fueron aprobadas las disposiciones emitidas del Poder Ejecutivo?][Fueron aprobadas por decreto Nº 34 de fecha 23 de enero de 1917 por el Soberano Congreso Nacional.]

#qa(25)[¿Quién era el Secretario de Estado en el Despacho de Instrucción Pública cuando se aprobó el decreto Nº 42?][Era el abogado Rómulo E. Durón.]

#qa(26)[¿Quién fue el general Manuel Bonilla?][Fue el primer presidente de la República que recibió honores con la ejecución del Himno Nacional. También fue el gobernante que en el año de 1904 encomendó a varios escritores nacionales la tarea de escribir himnos con el fin de escoger entre ellos el más adecuado para que sirviera de Himno Nacional.]

#qa(27)[¿En qué se basa el artículo 418 del Código de Instrucción Pública del 29 de marzo de 1923?][Que con él se instituyó el culto a la Bandera y el canto del Himno Nacional en todos los centros educativos del país.]

#qa(28)[¿Qué debe hacer un director después de haberse interpretado el Himno Nacional en la forma que señala la ley?][
  Debe proceder inmediatamente a la juramentación de la Bandera, la que teniéndola en sus manos y en presencia de todos los alumnos, dirá lo siguiente: "¿Juráis por vuestro honor, defender, venerar y hacer que se respete este símbolo sagrado?"

  Los alumnos contestarán diciendo "Sí, juramos" y el Director concluirá: "Así lo espera la Patria".

  En el momento de afirmar los alumnos "Sí juramos" deberán extender el brazo derecho, la mano extendida a la altura del pecho, bajándola al decir el Director: "Así lo espera la Patria".
]

#qa(29)[¿Qué constituyen las voces del Himno Nacional comprendidas desde la primera hasta la sexta estrofa?][Constituyen una alusión en orden cronológico de los principales hechos y fenómenos históricos, comenzando con la existencia precolombina y terminando con la organización del Estado libre, soberano e independiente.]

#qa(30)[¿Cómo se define la palabra HIMNO en términos generales?][HIMNO en términos generales es la expresión y símbolo de pueblos y naciones.]

#qa(31)[¿Cuáles son nuestros símbolos mayores?][Según su orden de creación son: el Escudo, la Bandera y el Himno Nacional.]

#qa(32)[¿Cuáles son nuestros Símbolos Menores?][Son la Madre, nuestros patricios o héroes nacionales, el idioma Nacional o lengua materna, el Pino, la Orquídea (_Brassavola Dibviana_), la Moneda, el Mapa, etc.]

#qa(33)[¿Cómo debemos marcar el compás de cuatro cuartos para dirigir la ejecución o entonación de nuestro Himno Nacional?][
  Debemos marcarlo siguiendo cuatro movimientos así: Primer movimiento (tiempo) hacia abajo, segundo movimiento (tiempo) hacia la izquierda, tercer movimiento (tiempo) hacia la derecha y el cuarto movimiento (tiempo) hacia arriba; por ejemplo:
  #figure(
    compas-cuatro-cuartos,
    caption: [Marcación del compás de cuatro cuartos: 1 abajo, 2 a la izquierda, 3 a la derecha, 4 arriba.],
  ) <fig-compas>
]

#qa(34)[¿Cómo es el Himno Nacional de Honduras en relación a los demás himnos de Centro América?][Es eminentemente poético y pacifista con excepción de la última estrofa que nos invita a defender la Patria, es menos extenso que el de Guatemala y El Salvador, y su música está inspirada en las marchas alemanas.]

#qa(35)[¿Qué dificultades presenta la música de nuestro Himno Nacional?][Presenta dificultades de entonación para las voces masculinas, siendo alcanzables con mayor facilidad las notas por las voces femeninas.]

#qa(36)[¿De dónde se origina la palabra HIMNO?][HIMNO viene del griego _hymnos_, que a su vez se deriva de _Hydo_, que significa: yo canto.]

#qa(37)[¿Cuál es el primer himno que da a conocer la historia humana?][El primer himno se cree que fue escrito veinte siglos antes de Jesucristo, data de la edad antigua, tiene caracteres religiosos y está dedicado a Brahma, Dios de los Brahamanes en la India.]

#qa(38)[¿En qué época y en qué lugar apareció el primer himno patriótico?][Apareció en Francia, en la edad moderna y contemporánea llamado por el pueblo francés "LA FRONDA" y un siglo después aparecieron los himnos "La Carmagnole", "La Marsellesa" y "La Ça-ira" cantados todos ellos por las masas populares.]

#qa(39)[¿Dónde se encuentra el verdadero mérito de los himnos?][El mérito de los himnos radica: en que sean la expresión intensa de las virtudes cívicas o religiosas de los pueblos para quienes son hechos.]

#qa(40)[En cuanto a la letra, ¿Qué críticas se le hacen a nuestro Himno Nacional?][En cuanto a la letra, se le atribuye que el poema es muy extenso; sin embargo son varios los himnos nacionales de América que son más extensos que el nuestro por ejemplo: Los himnos de Argentina, Colombia, Uruguay, Brasil, Guatemala, etc.]

#qa(41)[En cuanto a la música, ¿Qué críticas se le hacen a nuestro Himno Nacional?][En cuanto a la música se afirma que ha sido tachada de incongruente, no adecuada, sin ritmo elevado y sin carácter masculino que exprese los atributos de la nación hondureña.]

#qa(42)[¿Existen razones para afirmar que nuestro Himno Nacional es auténticamente original?][Existen muchas razones, desde el punto de vista literario a diferencia de otras composiciones poéticas, nos narra y nos relata las diferentes etapas de nuestra historia patria y desde el punto de vista musical podemos afirmar que no se parece parcial o totalmente con los himnos de otros países.]

#qa(43)[¿Qué nos dice el artículo Nº 7 del Decreto 131 emitido por el Soberano Congreso Nacional el 11 de Enero de 1982?][Nos dice que: "Son símbolos Nacionales: la Bandera, el Escudo y el Himno y que la ley establecerá sus características y regulará su uso".]

#qa(44)[¿Cuáles son los cuatro aspectos que contiene nuestro Himno Nacional?][Son los siguientes: el primero es Histórico, el segundo es Patriótico, el tercero es Jurídico y el cuarto es Artístico.]

#qa(45)[¿Por qué razón podemos afirmar que nuestro Himno Nacional es Patriótico?][Por su séptima y última estrofa.]

#qa(46)[¿Por qué razón podemos asegurar que es Histórico?][Porque en el orden cronológico de la primera a la sexta estrofa nos habla de acontecimientos ocurridos desde la época precolombina hasta nuestros días.]

#qa(47)[¿Por qué razón nuestro Himno Nacional tiene carácter Jurídico?][Porque está amparado en sus dos decretos que para nosotros los hondureños son leyes estos decretos son el Nº 42 de su emisión y el decreto Nº 34 de su aprobación.]

#qa(48)[¿Por qué razón nuestro Himno tiene carácter artístico?][Por su letra y por su música. En la letra nos encontramos con un bello poema y en la música con una extraordinaria obra musical.]

== B. De la Explicación del Himno Nacional en Forma Breve

#qa(49)[¿Cuál es la explicación del CORO de nuestro Himno Nacional?][En sus primeros cuatro versos se refiere a la Bandera que en su color azul simboliza al cielo que está cruzado por una franja blanca que significa paz, serenidad y pureza; las cinco estrellas nos hacen recordar el ideal morazanista de que los pueblos centroamericanos formaron una patria grande, fuerte, rica y respetada. Los otros cuatro versos restantes se refieren al escudo como el emblema de la Patria. Dentro de él está un mar que representa los dos océanos que bañan y protegen nuestras costas. El volcán que viene a ser nuestro territorio nacional, sobre él nace y resplandece el sol que fue imagen de adoración por nuestros antepasados y nos expresa en su plenitud que la vida productiva del país progresa y se desarrolla a manera de perenne juventud.]

#qa(50)[¿Cuál es la explicación de la primera estrofa del SOLO?][
  Se refiere a nuestro país que antes de ser descubierto por Cristóbal Colón en el año de 1502, estaba habitado por indígenas a los que Colón les llamó "indios". Así se encontraba nuestro país rodeado de inmensas riquezas vegetales, animales y minerales.

  La palabra india personifica a Honduras, y virgen porque hasta ese momento histórico no había sido visitada por personas extrañas. Hermosa por sus enormes riquezas naturales, bañadas por los dos mares así se encontraba nuestra Patria al hallazgo del descubridor.
]

#qa(51)[¿Cuál es la explicación de la segunda estrofa del SOLO?][Cristóbal Colón soñaba con encontrar una ruta más corta para llegar a las Indias Orientales, superando muchas dificultades organizó sus expediciones y se lanzó a navegar; siendo en el cuarto y último viaje que descubrió a Honduras tomando posesión del territorio el 17 de agosto del año 1502 en nombre de los Reyes Españoles Fernando e Isabel. Quedando desde entonces bajo el dominio de España nuestra patria que por lo pronto era llamada Hibueras.]

#qa(52)[¿Cuál es la explicación de la tercera estrofa del SOLO?][
  Después del descubrimiento hecho por Colón, vinieron los conquistadores españoles atraídos por la codicia, la curiosidad y la ambición. Y fue allá por el año de 1537 que los nativos de Copantl opusieron resistencia a los españoles reuniendo un numeroso ejército y poniéndolo bajo el mando de LEMPIRA, joven caudillo que se había destacado por su audacia y talento que acababa de desafiar a Don Pedro de Alvarado a su paso con rumbo a Buena Esperanza.

  Lempira estableció su campamento en las alturas de "CONGOLON", "COYOCUTENA" y "PIEDRA PARADA" pertenecientes al municipio de Erandique, repudiando la esclavitud impuesta por el gobernador Francisco Montejo. Lempira luchó seis meses defendiendo la integridad nacional hasta que en forma vil y traidora los españoles dieron muerte al caudillo siendo de esta manera inútil que nuestro héroe ofrendara su vida y su sangre por la defensa y la libertad de su pueblo.
]

#qa(53)[¿Cuál es la explicación de la cuarta estrofa del SOLO?][
  Tres siglos nuestra Patria estuvo sometida bajo el dominio de España, mientras nuestros nativos obedecían y servían como esclavos.

  Los anhelos de libertad por parte de nuestro pueblo se perdían entre la oprobiosa esclavitud.

  Por fin nuestra Patria escuchó el grito libertador que venía del otro lado del Océano Atlántico a través del movimiento revolucionario Francés.
]

#qa(54)[¿Cuál es la explicación de la quinta estrofa del SOLO?][
  Fue el movimiento político francés de 1789 el que hizo que predominara la voluntad del pueblo reconociendo los derechos de Libertad, Igualdad y Fraternidad bajo el liderazgo del orador y estadista Jorge Jacobo Dantón. El Rey Luis XVI resultó débil ante el poderío de sus ministros, de la nobleza y el clero que se oponían a las reformas políticas y sociales en beneficio del pueblo. De tal forma que al intentar salir de Francia el Rey fue condenado a muerte por conspirar contra la libertad y la seguridad del Estado.

  En este tiempo se estableció la obligación de rendir culto a la "Razón" que fue elevada a la categoría de Diosa de los franceses.
]

#qa(55)[¿Cuál es la explicación de la sexta estrofa del SOLO?][
  Así como Francia nuestra Patria también logró romper las cadenas que la ataban proclamando su independencia de España un 15 de septiembre de 1821.

  Los pliegos que contenían la proclama de independencia llegaron a Tegucigalpa en la tarde del día 28 de septiembre suceso que fue celebrado con júbilo y respeto por toda la ciudadanía.

  Desde entonces desapareció la dominación española a manera de un ave negra y dañina que se perdió en el horizonte para que nuestra Patria quedara libre.
]

#qa(56)[¿Cuál es la explicación de la séptima estrofa del SOLO?][Nuestra Patria no será mancillada mientras sus hijos estemos prestos a defenderla con honor, lealtad, valor, dignidad y sacrificio cobijados todos con nuestra bandera nacional que para nosotros es sagrada, porque encierra el orgullo y la dignidad colectiva de todo el pueblo hondureño. Morir por defender nuestra Patria significará llenarnos de gloria y será un gran ejemplo para las generaciones futuras.]

== C. De la Bandera, su Historia, usos y otros datos

#qa(57)[¿Qué es la Bandera?][En su más alta significación, es el símbolo de la nacionalidad y representación genuina de la Patria.]

#qa(58)[¿Qué simboliza la Bandera?][Simboliza el manto o sea el vestido inmaculado de la Patria.]

#qa(59)[¿Cuál es la representación más antigua que se conoce con respecto a la Bandera?][Según lo revelan las pinturas de cerámica descubiertas en las tumbas de la época primaria en Egipto.]

#qa(60)[¿Cómo consideraban los Egipcios a la Bandera?][Los Egipcios consideraban a la Bandera como un símbolo de unión entre los hombres de una misma causa y su sola presencia en los combates, servía para guiarlos y reunirlos.]

#qa(61)[¿Quiénes le dieron su denominación de Bandera?][Los romanos en la edad media le dieron la denominación de _Bamdum_, que quiere decir Bandera; para significar el antiguo _signum_. Los legionarios romanos la honraban con sus proezas y juraban por ella y le brindaban todo el respeto y veneración que merece.]

#qa(62)[¿Qué Bandera quedó usando Honduras al independizarse del dominio español?][Quedó usando la Bandera de la Unión Centroamericana.]

#qa(63)[¿En qué fecha se celebra el Día de la Bandera Nacional?][Se celebra el 1º de septiembre de cada año establecido por decreto Legislativo Nº 84-91 del 9 de mayo de 1995 y publicado en la Gaceta Nº 27.670. (Este decreto deroga al Nº 5 que establecía como día de la Bandera Nacional el 14 de junio).]

#qa(64)[¿Con qué decreto el Congreso Nacional aprobó a la Bandera como símbolo Nacional?][Con el decreto No. 7 del 16 de febrero de 1866.]

#qa(65)[¿Qué reformas estableció el Congreso Nacional mediante el decreto No. 29 del 18 de enero de 1949?][Estableció que nuestra bandera constará de dos franjas color azul turquesa y una blanca al centro la que llevará cinco estrellas. El ancho de las tres franjas deberá estar contenido dos veces en la longitud formando un rectángulo.]

#qa(66)[¿Qué simbolizan y qué representan las franjas azules de nuestra Bandera Nacional?][Simbolizan el hermoso cielo que nos cubre "como una bendición de Dios" los sublimes ideales, los más altos sentimientos de nuestro amor fraternal y también representan los dos mares que bañan las costas del territorio nacional.]

#qa(67)[¿Qué significa la franja blanca?][Significa el constante anhelo de paz de los hondureños y la pureza que debe reinar en sus espíritus.]

#qa(68)[¿Qué simbolizan las cinco estrellas azules?][Simbolizan el reclamo constante de nuestro héroe General Francisco Morazán para que los pueblos centroamericanos vuelvan a formar una sola unidad granítica, imperioso legado que dejó a la juventud centroamericana.]

#qa(69)[¿Cómo debe interpretarse la situación de las cinco estrellas dentro del cuadrilongo de la Bandera Nacional?][
  Deberá interpretarse así:

  La estrella del centro representa a la República de Honduras, la del noroeste a Guatemala, la del nordeste a Nicaragua, la del sureste a El Salvador, y, al sureste, la de Costa Rica.
]

#qa(70)[¿Qué protección debemos dar a nuestra Bandera?][Debemos conservarla siempre inmaculada, porque es el manto, el vestido sagrado de la patria, por eso el artículo 3o. del decreto que la instituye, prohíbe usar en ella "inscripciones de ninguna clase".]

#qa(71)[¿Cuál es la declaratoria que en base a la ley hace un director a un estudiante en el momento de conferirle un título, grado u otra investidura de profesional?][
  El Director colocará en manos del candidato la Bandera Nacional, tomándole la siguiente declaración:

  (Director): "¿Prometéis ante esta Bandera que tenéis en vuestras manos, representativa del honor nacional, dedicaros al ejercicio honrado de la profesión que el Estado os otorga, procurando aumentar cada día el caudal de vuestros conocimientos para crédito de este centro de enseñanza que os educó, en compensación de los esfuerzos empeñados por la nación en vuestra cultura?".

  - El estudiante contestará: "Sí prometo".
  - El Director continuará: "¿Prometéis contribuir con vuestras luces de profesional y con vuestro esfuerzo de ciudadano a defender y enaltecer en toda ocasión el nombre de vuestra Patria?"
  - El estudiante responderá: "Sí prometo".
  - Luego el director concluirá diciendo:

  "En consecuencia, yo, (director de este centro educativo) en nombre de la República de Honduras os confiero el honroso (Título o grado) de #box(width: 6cm, line(length: 100%, stroke: 0.5pt))."
]

#qa(72)[¿Qué Banderas existieron durante el período colonial en Honduras?][
  Existieron las siguientes banderas:
  #v(0.3em)
  #lista(
    [a.], [*El Pabellón Real:* con fondo blanco, llevando en el centro el Real Escudo de Armas de España.],
    [b.], [*El Pendón Imperial:* con fondo amarillo figurando en el centro un águila negra con dos cabezas. En el pecho del águila estaba el Real Escudo de Armas de España.],
    [c.], [*El Pendón Real:* formado por tres franjas horizontales: roja, amarilla, roja; en el centro aparecía un óvalo con las Armas de Castilla y de León.],
  )
]

#qa(73)[¿Qué es indispensable para coincidir con una perfecta uniformidad del color azul de nuestra Bandera?][Es indispensable que el Estado pida la tela en cantidad suficiente, para la confección de las Banderas de toda la República, debiendo hacer lo mismo con la tela para la franja blanca, porque a veces no es posible encontrarla en el comercio en las condiciones requeridas.]

#qa(74)[¿Qué es recomendable para la confección de nuestra Bandera?][Un asunto importante es el de escoger con acierto la tela de las franjas superior e inferior, que debe ser de color azul oscuro o turquí, de tafetán, seda o de cualquier otra clase de tela fina, debiendo ser de la misma calidad la tela para la franja blanca que va en el centro.]

#qa(75)[¿Qué recomendaciones debemos tomar en cuenta para un correcto uso y conservación de la Bandera?][
  Se deben tomar en cuenta las siguientes recomendaciones:
  #v(0.3em)
  #lista(
    [a.], [Por respeto y estimación, y para evitar su deterioro, nuestra Bandera Nacional no debería izarse cuando el tiempo se muestre inclemente, aunque el día sea de los expresamente consignados en las disposiciones oficiales para ejecutar este acto.],
    [b.], [La Bandera deberá izarse en las fechas y actos oficiales que el Supremo Poder Ejecutivo ordene.],
    [c.], [Como el ejercicio del sufragio es un acto de verdadero civismo, la Bandera debe izarse el día o días que haya práctica de elecciones.],
    [d.], [Cuando nuestra Bandera sea desplegada en desfiles públicos, debe llevarse en una pequeña asta hacia la derecha; cuando vaya acompañada de otra bandera, siempre ocupará la derecha; si la acompañan dos, ocupará el centro, si varias, en fila transversal, se colocará al frente y en el centro.],
    [e.], [Cuando el desfile sea en carro, deberá desplegarse en una pequeña asta fijada al frente del vehículo. Jamás se colocará en la parte posterior.],
    [f.], [Sobre o la derecha de nuestra Bandera no se pondrá ninguna otra.],
    [g.], [Siempre hay que tener especial cuidado en evitar que la Bandera se ponga en contacto con lo que está abajo, suelo, agua, piedras, basuras, etc.],
    [h.], [Deberá evitarse su uso como cortinaje. No se usará festoneada, tirada hacia atrás o verticalmente, ni en pliegues sobre el antebrazo, sino que deberá caer libremente.],
    [i.], [No se utilizará la Bandera para propaganda, ni bordarse en cojines, tapetes, manteles o pañuelos; también deberá evitarse su impresión en servilletas de papel, etiquetas de botellas o cosa alguna de uso temporal.],
    [j.], [No deben pegarse al asta donde se iza la Bandera, anuncios o propaganda de ninguna clase.],
    [k.], [Cuando el lienzo de la Bandera se encuentra sumamente deteriorado, se destruirá en forma digna, lo más aconsejable es la incineración.],
    [l.], [Cuando se ejecute el Himno Nacional en presencia de la Bandera, se dirigirá la cara hacia ella y se le hará el saludo correspondiente, permaneciendo así hasta el final.],
    [ll.], [En una columna que va de marcha y porta la Bandera, el saludo deberá hacerse en el preciso momento que ésta pasa.],
    [m.], [Al desplegarse la Bandera, todas las personas presentes dirigirán la cara hacia ella y la saludarán.],
    [n.], [Siendo el Congreso la alta Representación Nacional, debiera izarse en el Palacio Legislativo, durante el tiempo que tengan lugar sus sesiones ordinarias y extraordinarias.],
    [ñ.], [En los actos de desvelización de estatuas o monumentos, ocupará la derecha de éstos o la del orador.],
    [o.], [Cuando no hay tribuna se colocará a la derecha del sitial de honor en las reuniones cívicas. En el salón de sesiones del Congreso Nacional, se colocará a la derecha de la Mesa Directiva. Cualquier otra bandera ocupará la izquierda.],
    [p.], [Cuando en una procesión fúnebre deba cubrir el ataúd, se colocará con el frente o anverso hacia arriba y la parte anterior hacia la cabeza. En ningún caso se permitirá que baje al sepulcro ni toque tierra.],
  )
]

#qa(76)[¿Cómo debe doblarse la Bandera después de haber concluido los actos oficiales?][
  Debe doblarse así:

  La franja superior se plegará longitudinalmente, por el reverso, la franja blanca, tal como lo indica la gráfica en su "primera fase", a continuación se plega la franja inferior a la blanca por el anverso, "fase segunda" de la gráfica; seguidamente se dobla en forma transversal por la mitad, llevando de la misma manera la extensión del cuadro que figura en la parte final de la "tercera fase", una vez a la derecha y otra a la izquierda; y por último, se dobla diagonalmente para llegar a la "forma final" que indica la gráfica. Esta operación se ejecutará mejor entre dos personas.
]

// Estrella de cinco puntas centrada en (cx, cy), radio exterior r
#let estrella(cx, cy, r, color: azul) = place(polygon(
  fill: color,
  ..range(10).map(i => {
    let ang = -90deg + i * 36deg
    let rr = if calc.even(i) { r } else { r * 0.382 }
    (cx + rr * calc.cos(ang), cy + rr * calc.sin(ang))
  }),
))

// Fases del doblado de la Bandera (largo = 2 × ancho)
#let bandera-largo = 4.4cm
#let bandera-franja = bandera-largo / 6
#let bandera-borde = 0.6pt + azul

// Franja blanca con las cinco estrellas, a partir de la altura y0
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
    // Bandera extendida
    box(width: L, height: 3 * f, {
      place(dy: 0 * f, rect(width: L, height: f, fill: azul))
      place(dy: 2 * f, rect(width: L, height: f, fill: azul))
      franja-blanca(f)
      place(rect(width: L, height: 3 * f, stroke: bandera-borde))
    })
  } else if n == 1 {
    // Franja superior plegada por el reverso
    box(width: L, height: 2 * f, {
      place(dy: f, rect(width: L, height: f, fill: azul))
      franja-blanca(0cm)
      place(rect(width: L, height: 2 * f, stroke: bandera-borde))
    })
  } else if n == 2 {
    // Franja inferior plegada sobre la blanca por el anverso
    box(width: L, height: f, rect(width: L, height: f, fill: azul))
  } else if n == 3 {
    // Doblada transversalmente por la mitad; el cuadro final se dobla en diagonal
    let w = L / 2
    box(width: w, height: f, {
      place(rect(width: w, height: f, fill: azul))
      place(polygon(fill: white, stroke: bandera-borde, (w - f, 0cm), (w, 0cm), (w, f)))
      place(rect(width: w, height: f, stroke: bandera-borde))
    })
  } else {
    // Forma final: triángulo
    box(width: f, height: f, place(polygon(fill: azul, (0cm, 0cm), (f, 0cm), (0cm, f))))
  }
}

#let fase(n, nombre) = stack(
  dir: ttb,
  spacing: 0.35em,
  bandera-fase(n),
  text(size: 11pt)[#nombre],
)

#block(breakable: false, below: 1.6em)[
  #heading(level: 3)[D. Gráfica ilustrativa para doblar nuestra Bandera Nacional]
  #v(0.6em, weak: true)
  #grid(
    columns: (1fr,),
    align: center,
    row-gutter: 0.9em,
    fase(0)[Bandera Nacional],
    fase(1)[Primera Fase],
    fase(2)[Segunda Fase],
    fase(3)[Tercera Fase],
    fase(4)[Fase Final],
  )
]

#qa(77)[¿Cómo se debe confeccionar nuestra Bandera Nacional?][Primero debemos seleccionar con certeza la tela de las franjas superior e inferior que deben ser de color azul oscuro o turquí, de tafetán, seda o cualquier otra clase de tela fina, debiendo ser de la misma calidad la tela para la franja blanca que va en el centro. Unidas las franjas horizontalmente, se tiene el cuidado de llevar con exactitud sobre el largo dos veces la medida del ancho total de las franjas. Terminada esta operación se procede a colocar las cinco estrellas en el centro de la franja blanca.]

// Figura ilustrativa para confeccionar la Bandera: cuadrilátero ABCD,
// quiebres ef y gh, cuadrilongo onmp, perpendiculares ij y kl
#let figura-confeccion = {
  let (L, H) = (8cm, 4cm)
  let f = H / 3
  let m = 0.5cm // margen para los rótulos
  let r = 0.2cm // radio de las estrellas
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
  // Puntos del cuadrilongo onmp (centros de las estrellas)
  let (x1, x2) = (L / 3 + r, 2 * L / 3 - r)
  let (y1, y2) = (f + 0.3 * f, 2 * f - 0.3 * f)
  box(width: L + 2 * m, height: H + 2 * m, {
    // Franjas
    place(dx: m, dy: m, rect(width: L, height: f, fill: azul.lighten(80%)))
    place(dx: m, dy: m + 2 * f, rect(width: L, height: f, fill: azul.lighten(80%)))
    seg((0cm, f), (L, f), fina)
    seg((0cm, 2 * f), (L, 2 * f), fina)
    place(dx: m, dy: m, rect(width: L, height: H, stroke: 0.8pt + azul))
    // Quiebres ef y gh
    seg((L / 3, 0cm), (L / 3, H), punteada)
    seg((2 * L / 3, 0cm), (2 * L / 3, H), punteada)
    // Perpendiculares ij y kl
    seg((x1, f), (x1, 2 * f), guia)
    seg((x2, f), (x2, 2 * f), guia)
    // Diagonales op y mn
    seg((x1, y1), (x2, y2), guia)
    seg((x2, y1), (x1, y2), guia)
    // Estrellas
    for (x, y) in ((x1, y1), (x2, y1), (x1, y2), (x2, y2), (L / 2, H / 2)) {
      estrella(m + x, m + y, r)
    }
    // Rótulos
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

#block(breakable: false, below: 0.6em)[
  #heading(level: 3)[E. Figura ilustrativa para confeccionar nuestra Bandera Nacional]
  #v(0.6em, weak: true)
  #grid(columns: (1fr,), align: center, figura-confeccion)
]

#block(
  fill: luma(245),
  inset: 10pt,
  radius: 3pt,
  below: 1em,
)[
  La presente gráfica demuestra claramente como deben colocarse las cinco estrellas: el cuadrilátero ABCD representa la extensión de la bandera, las líneas punteadas: _ef_ y _gh_, indican los quiebres que deberán ser bien marcados al doblar la bandera en tres partes iguales, situando las estrellas en el cuadrilongo _onmp_, de modo que sus puntas laterales rocen los quiebres, _ef_ y _gh_, descansando en sus puntas inferiores, de tal modo que las perpendiculares _ij_ y _kl_ puedan pasar por sus ángulos entrantes y salientes, quedando sus puntas a una distancia proporcional de las uniones de las franjas azules con la blanca; la quinta estrella deberá colocarse de tal manera que su centro coincida con el punto donde se cruzan las diagonales _op_ y _mn_, descansando siempre en las puntas inferiores.

  Confeccionada nuestra bandera en la forma indicada, las estrellas resultan en situación simétrica y en la parte anterior de ellas quedará un espacio igual al de la parte posterior de la bandera.

  Desde la bandera más pequeña hasta la más grande, siempre será nuestra Bandera, si el largo contiene exactamente dos veces el ancho y las estrellas se colocan en la forma requerida.
]

#qa(78)[¿Para contribuir a cultivar y fomentar el amor a la Patria, qué se recomienda a los directores de todos los centros educativos del país?][Se recomienda premiar y estimular a todos aquellos alumnos que se hallan destacado por su conducta, aplicación y aprovechamiento; con el alto honor de encabezar y portar en sus manos nuestra Bandera Nacional, durante los desfiles y actos cívicos oficiales, confiriéndoles preseas y haciendo menciones honoríficas de ellos.]

== F. Del escudo, su significado e interpretación de sus atributos

#qa(79)[¿En términos generales cómo se define el Escudo?][Se define como "el campo, superficie o espacio en que se portan los blasones de reinos, repúblicas o familias" con motivos o figuras que pródigamente ofrece la naturaleza.]

#qa(80)[¿Qué simboliza el Escudo?][Simboliza la materia, el cuerpo divino de la Patria.]

#qa(81)[¿Mediante qué decreto fue establecido nuestro Escudo Nacional?][Fue establecido mediante decreto No. 16 del 10 de enero de 1935, a través del Congreso Nacional.]

#qa(82)[¿Cómo está estructurado el Escudo Nacional?][El Escudo Nacional se compone de un triángulo equilátero, en su base un volcán entre dos castillos, sobre ellos, está un arco iris y debajo de éste, tras el volcán, se levanta un Sol esparciendo luz.]

#qa(83)[¿Qué posición ocupa el Triángulo?][El triángulo se encuentra colocado sobre un terreno que figura bañado por dos mares. En torno a él un óvalo que contiene en letras de oro: "República de Honduras, Libre, Soberana e Independiente, 15 de Septiembre de 1821".]

#qa(84)[¿Qué aparece en la parte superior del óvalo?][Aparece una aljaba de flechas, de la que cuelgan cuernos de la abundancia, sobresaliendo todo a través de una cordillera de montañas, de donde despuntan tres árboles de roble a la derecha, tres pinos a la izquierda y en distribución conveniente, unas minas, una barra, un barreno, una cuña, una almádena y un martillo.]

#qa(85)[¿Qué significa el Triángulo Equilátero?][El Triángulo Equilátero significa la perfecta igualdad de todos los hondureños ante la ley, y que en aras de una verdadera democracia todos debemos gozar de los mismos derechos y obligaciones sin distinción de fueros ni privilegios para nadie.]

#qa(86)[¿Qué representa y qué simboliza el volcán?][El volcán representa el aspecto físico del territorio nacional y simboliza el ardor, la valentía y el coraje con que los hijos de Honduras debemos defender su integridad.]

#qa(87)[¿Dónde se sitúan los dos castillos y qué significan?][Uno se sitúa en Omoa, departamento de Cortés, protegiendo las costas del mar Caribe y el otro situado en el golfo de Fonseca, región del Pacífico; simbolizan las fortalezas en que se puso a prueba el valor y coraje de la raza aborigen, ante cuyos muros se estrelló muchas veces la furia del conquistador.]

#qa(88)[¿Qué simboliza el sol naciente?][Simboliza la libertad y el amor a la patria, virtudes por las que murió Lempira primer defensor de nuestra integridad nacional.]

#qa(89)[¿Qué simbolizan los dos mares?][Los dos mares uno el Caribe o de las Antillas y el otro mar Pacífico, simbolizan las rutas que siguió Colón para llegar a estas tierras y por medio de ellos nos comunicamos con otros continentes.]

#qa(90)[¿Qué simboliza el óvalo y qué contiene en su interior?][Simboliza el rectángulo donde se guarda la gloriosa fecha de nuestra independencia de España, conteniendo en su interior la leyenda que dice: "REPÚBLICA DE HONDURAS LIBRE SOBERANA E INDEPENDIENTE 15 DE SEPTIEMBRE DE 1821".]

#qa(91)[¿Qué aparece en la parte superior e inferior del óvalo?][En la parte superior aparece una aljaba de flechas, de la que cuelgan los cuernos de la abundancia; en la parte inferior sobresale una cordillera de montañas, de donde despuntan tres árboles de roble a la derecha, tres pinos a la izquierda y en distribución conveniente, dos bocaminas, una barra, un barreno, una cuña, una almádena y un martillo.]

#qa(92)[¿Qué simboliza la aljaba llena de flechas?][Simboliza las armas que usaron nuestros antepasados en defensa de la soberanía nacional.]

#qa(93)[¿Qué simbolizan los cuernos de la abundancia?][Simbolizan la riqueza vegetal de Honduras que nos invita a explotarla mediante el trabajo digno y enaltecedor.]

#qa(94)[¿Qué significa la cordillera de montañas?][Significa que nuestro territorio por su situación geográfica es accidentado y sumamente montañoso, con variedad de clima.]

#qa(95)[¿Qué significan los robles?][Significan el vigor, el arrojo y la fortaleza del hondureño dedicado al trabajo.]

#qa(96)[¿Qué significan los pinos?][El pino es nuestro árbol nacional por su abundancia y utilidad, y simbolizan la perfecta verticalidad o sea que nosotros los hondureños debemos ser tan verticales como nuestros pinos.]

#qa(97)[¿Qué significan las minas?][Significan las riquezas minerales aún no explotadas por los hondureños.]

#qa(98)[¿Qué simbolizan las herramientas?][Las herramientas simbolizan el reclamo constante que la patria hace a sus hijos invitándonos a todos al trabajo y son cinco: La barra, el barreno, la cuña, la almádena y el martillo.]

#qa(99)[¿Qué simboliza el arco iris?][Simboliza la paz, la unión y la armonía que debe reinar en toda la familia hondureña.]

#qa(100)[¿Qué simboliza el cielo azul de nuestro Escudo Nacional?][Simboliza justicia, verdad, lealtad, caridad y hermosura, virtudes supremas que todos los hondureños debemos mantener incólumes; ese cielo azul que todos los días vemos nos recuerda la grandeza de Dios, autor y creador de todo cuanto existe.]

// ──────────────────────── Himno Nacional ────────────────────────
// Letra de cada estrofa (se usa en el himno y en su explicación)
#let letra-coro = [
  Tu bandera es un lampo de cielo \
  por un bloque de nieve cruzado; \
  y se ven en su fondo sagrado \
  cinco estrellas de pálido azul; \
  en tu emblema, que un mar rumoroso \
  con sus ondas bravías escuda, \
  de un volcán tras la cima desnuda, \
  hay un astro de nítida luz.
]

#let letra-1 = [
  India virgen y hermosa dormías \
  de tus mares al canto sonoro, \
  cuando echada en tus cuencas de oro \
  el audaz navegante te halló; \
  y al mirar tu belleza extasiado, \
  al influjo ideal de tu encanto, \
  la orla azul de tu espléndido manto \
  con su beso de amor consagró.
]

#let letra-2 = [
  De un país donde el sol se levanta, \
  más allá del atlante azulado, \
  aquel hombre te había soñado \
  y en tu busca a la mar se lanzó. \
  Cuando erguiste la pálida frente, \
  en la viva ansiedad de tu anhelo, \
  bajo el dombo gentil de tu cielo, \
  ya flotaba un extraño pendón.
]

#let letra-3 = [
  Era inútil que el indio, tu amado, \
  se aprestara a la lucha con ira, \
  porque envuelto en su sangre Lempira \
  en la noche profunda se hundió; \
  y de la épica hazaña, en memoria, \
  la leyenda tan solo ha guardado \
  de un sepulcro el lugar ignorado \
  y el severo perfil de un peñón.
]

#let letra-4 = [
  Por tres siglos tus hijos oyeron \
  el mandato imperioso del amo; \
  por tres siglos tu inútil reclamo \
  en la atmósfera azul se perdió; \
  pero un día de gloria tu oído \
  percibió poderoso y distante \
  que allá lejos, por sobre el atlante \
  indignado rugía un león.
]

#let letra-5 = [
  Era Francia, la libre, la heroica, \
  que en sus sueños de siglos dormida \
  despertaba iracunda a la vida \
  al reclamo viril de Dantón; \
  era Francia que enviaba a la muerte \
  la cabeza del rey consagrado \
  y que alzaba, soberbia a su lado \
  el altar de la Diosa Razón.
]

#let letra-6 = [
  Tú también ¡Oh mi patria! te alzaste \
  de tu sueño servil y profundo; \
  tú también enseñastes al mundo \
  destrozando el infame eslabón. \
  Y en tu suelo bendito, tras la alta \
  cabellera del monte salvaje \
  como un ave de negro plumaje \
  la colonia fugaz se perdió.
]

#let letra-7 = [
  Por guardar ese emblema divino \
  marcharemos ¡Oh Patria! a la muerte; \
  generosa será nuestra suerte \
  si morimos pensando en tu amor. \
  Defendiendo tu santa bandera, \
  y en tus pliegues gloriosos cubiertos, \
  serán muchos, Honduras, tus muertos, \
  pero todos caerán con honor.
]

#let refran = align(center, text(style: "italic", size: 11pt)[Tu bandera, etc., etc.])
#let coro = estrofa[CORO][#letra-coro]

= Himno Nacional de Honduras

#align(center)[
  Letra: Augusto C. Coello \
  Música: Carlos Hartling
]
#v(1.5em)

#coro

#columns(2, gutter: 1.5em)[
  #estrofa[I][#letra-1 #v(0.4em) #refran]
  #estrofa[II][#letra-2 #v(0.4em) #refran]
  #estrofa[III][#letra-3 #v(0.4em) #refran]
  #estrofa[IV][#letra-4 #v(0.4em) #refran]
  #estrofa[V][#letra-5 #v(0.4em) #refran]
  #estrofa[VI][#letra-6 #v(0.4em) #refran]
  #estrofa[VII][#letra-7]
  #coro
]

// ───────────────── Argumento y explicación del Himno ─────────────────
// Resumen de estudio basado en la explicación oficial
// del Lic. Gualberto Cantarero Palacios.
#let rotulo-azul(t) = text(weight: "bold", fill: azul)[#t]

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

= Argumento y Explicación del Himno Nacional

La explicación oficial del Himno Nacional de Honduras fue elaborada por el Lic. Gualberto Cantarero Palacios. En las páginas siguientes se presenta, estrofa por estrofa, el *argumento* (la idea central que desarrolla cada estrofa) y una *explicación* de su contenido, con los hechos históricos, personajes y símbolos a los que se refiere el poeta.

#explicacion[Coro][#letra-coro][
  Describe los dos grandes símbolos de la Patria: la Bandera y el Escudo Nacional.
][
  Los cuatro primeros versos describen la *Bandera*. El azul es un pedazo de cielo ("lampo de cielo") atravesado por la franja blanca ("bloque de nieve"), que representa la paz, la serenidad y la pureza que deben vivir en el espíritu de cada hondureño. Las cinco estrellas azules recuerdan que los estados de Centroamérica, hoy separados, formaron una sola nación, y expresan el anhelo de que vuelvan a unirse en una patria grande, fuerte, rica y respetada.

  Los cuatro versos restantes describen el *Escudo* ("tu emblema"), que lleva la inscripción con la fecha de nuestra independencia, el 15 de septiembre de 1821. El mar agitado ("rumoroso", de "ondas bravías") representa los dos océanos que bañan y protegen nuestras costas. El volcán es como un centinela que vigila la integridad del territorio nacional. El sol ("astro de nítida luz") que aparece tras su cima fue venerado por nuestros antepasados indígenas como centro del universo y fuente de vida; su salida significa que la vida de la nación comienza y se renueva cada día.
]

#explicacion[Primera estrofa][#letra-1][
  Honduras antes de la llegada de los españoles y su descubrimiento por Cristóbal Colón en 1502.
][
  El poeta personifica a Honduras como una hermosa joven indígena. Es "virgen" porque ningún extranjero había pisado todavía su suelo y su honra se conservaba intacta; su belleza son las riquezas naturales de sus campos, ríos y montañas ("tus cuencas de oro").

  "Dormía" porque vivía ajena a la civilización europea, arrullada por el canto de sus mares. Así la encontró en 1502 "el audaz navegante", Cristóbal Colón, que quedó maravillado ante tanta hermosura. El "beso de amor" sobre "la orla azul de tu espléndido manto" son las olas del mar que bañan sus playas, como si consagraran el descubrimiento.
]

#explicacion[Segunda estrofa][#letra-2][
  El sueño y la travesía de Colón, y la toma de posesión de nuestra tierra en nombre de España.
][
  Colón venía de Europa, "un país donde el sol se levanta", al otro lado del Atlántico ("el atlante azulado"). Estaba convencido de que más allá del mundo conocido existían otras tierras: por eso se dice que "te había soñado". Después de largas gestiones ante las cortes de Portugal y de España, organizó su primera expedición y se lanzó al mar en busca de lo que imaginaba.

  En su cuarto y último viaje llegó a nuestras costas y el 17 de agosto de 1502 tomó posesión de la tierra, llamada al principio Hibueras, en nombre de los Reyes Católicos, Fernando e Isabel. Cuando la joven indígena despertó ("erguiste la pálida frente"), vio con sorpresa e inquietud que bajo su cielo ya ondeaba una bandera desconocida ("un extraño pendón"): la de España.
]

#explicacion[Tercera estrofa][#letra-3][
  La conquista española y la resistencia indígena encabezada por Lempira (1537).
][
  Después del descubrimiento vino la conquista. Los españoles, movidos por la ambición y el deseo de riquezas, fueron sometiendo el territorio mientras los pueblos indígenas se defendían con los medios que tenían.

  Hacia 1537, las tribus de la región de Cerquín se aliaron y formaron un ejército bajo el mando de *Lempira*, joven cacique conocido por su valor y su habilidad militar. Se fortificó en los peñoles de Congolón, Coyocutena y Piedra Parada, en la zona de la actual Erandique, departamento de Lempira. El gobernador Francisco de Montejo envió contra él al capitán Alonso de Cáceres, que lo mantuvo sitiado unos seis meses sin poder vencerlo.

  Al final los españoles recurrieron a la traición: con el pretexto de parlamentar bajo una bandera de paz, un soldado le disparó en la frente y Lempira cayó por el despeñadero ("en la noche profunda se hundió"). Su sacrificio fue heroico, pero no logró detener la conquista ("era inútil"). De aquella hazaña solo quedan la leyenda, una tumba cuyo lugar nadie conoce y la silueta del peñón donde cayó.
]

#explicacion[Cuarta estrofa][#letra-4][
  Los tres siglos de dominación colonial y el primer eco de libertad que llega desde Europa.
][
  Durante unos trescientos años los hondureños vivieron sometidos a las autoridades españolas que gobernaban en nombre del Rey, en una condición que la explicación oficial compara con la esclavitud ("el mandato imperioso del amo").

  En el pueblo crecía el deseo de ser libre, pero sus quejas no eran atendidas y se perdían sin efecto ("tu inútil reclamo en la atmósfera azul se perdió"). Hasta que un día llegó, desde el otro lado del Atlántico, la noticia de un gran movimiento revolucionario: es el "león" que rugía indignado.
]

#explicacion[Quinta estrofa][#letra-5][
  La Revolución francesa, ejemplo de lucha por la libertad para los pueblos oprimidos.
][
  El "león" de la estrofa anterior es Francia. A partir de 1789 el pueblo francés se rebeló contra el poder absoluto del rey, la nobleza y el clero, y proclamó la soberanía del pueblo con los ideales de libertad, igualdad y fraternidad.

  Uno de sus líderes fue Georges Jacques Danton (Jorge Jacobo Dantón), orador y estadista cuya voz impulsó la revolución ("el reclamo viril de Dantón"); más tarde quiso moderar los excesos del Terror de 1793 y fue ejecutado al año siguiente. El rey Luis XVI, débil ante sus ministros, nobles y clero, intentó huir de Francia y fue condenado a muerte por conspirar contra la libertad y la seguridad del Estado ("la cabeza del rey consagrado"). Los revolucionarios llegaron a rendir culto a la razón, elevándola a la categoría de diosa ("el altar de la Diosa Razón"). Este ejemplo despertó en las colonias americanas el deseo de su propia independencia.
]

#explicacion[Sexta estrofa][#letra-6][
  La independencia de Honduras el 15 de septiembre de 1821.
][
  Igual que Francia, Honduras despertó de su largo sueño de servidumbre ("tu sueño servil y profundo") y mostró al mundo que había roto las cadenas del coloniaje ("destrozando el infame eslabón"). La independencia se proclamó el 15 de septiembre de 1821; la noticia llegó a Tegucigalpa la tarde del 28 de septiembre y fue celebrada con alegría por los vecinos reunidos en la sala del Ayuntamiento.

  El dominio español desapareció entonces de nuestro suelo como "un ave de negro plumaje", imagen de algo sombrío y dañino, que se pierde detrás de las montañas ("la alta cabellera del monte salvaje").
]

#explicacion[Séptima estrofa][#letra-7][
  El juramento de los hondureños de defender la Patria y su Bandera hasta la muerte.
][
  Es la estrofa del compromiso. Los hijos de Honduras juran poner todas sus fuerzas, unidos y leales en pensamiento, sentimiento y voluntad, para que la Patria siga siendo libre, soberana e independiente. Consideran una suerte "generosa" morir pensando en ella, porque el amor a la Patria está por encima de todo.

  La Bandera es sagrada ("emblema divino", "santa bandera") porque encierra la dignidad de todo el pueblo y representa la victoria y la grandeza, tanto en la paz como en la guerra. Por defenderla, los hondureños están dispuestos a caer envueltos en sus pliegues, aunque sean muchos, pero siempre con honor, dejando a las generaciones futuras un ejemplo digno de imitar.
]
