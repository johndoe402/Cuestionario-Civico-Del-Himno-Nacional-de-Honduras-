use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));

my ($entrada, $base) = @ARGV;
open my $f, '<:encoding(UTF-8)', $entrada or die "$entrada: $!";
my $html = do { local $/; <$f> };

$html =~ s{.*?<body[^>]*>}{}s;
$html =~ s{</body>.*}{}s;
$html =~ s{<nav\b.*?</nav>}{}gs;
$html =~ s{<details\b[^>]*id="contenido".*?(?=<h2)}{}s;
$html =~ s{<a\b[^>]*class="arriba"[^>]*>.*?</a>}{}gs;
$html =~ s{<svg\b.*?</svg>}{\n\n*(Gráfica disponible en la página web y en el PDF.)*\n\n}gs;
$html =~ s{\s*\n\s*}{ }g;

$html =~ s{<table>(.*?)</table>}{tabla($1)}gse;
$html =~ s{<a\b[^>]*class="boton"[^>]*href="([^"]*)"[^>]*>(.*?)</a>}{"\n\n[$2](" . enlace($1) . ")\n\n"}gse;
$html =~ s{<a\b[^>]*href="([^"]*)"[^>]*>(.*?)</a>}{"[$2](" . enlace($1) . ")"}gse;

for my $n (1 .. 6) {
  my $marca = '#' x $n;
  $html =~ s{<h$n\b[^>]*>(.*?)</h$n>}{\n\n$marca $1\n\n}gs;
}

$html =~ s{<img\b([^>]*)>}{imagen($1)}ge;
$html =~ s{<figcaption\b[^>]*>(.*?)</figcaption>}{\n\n*$1*\n\n}gs;
$html =~ s{</?(?:strong|b)>}{**}g;
$html =~ s{</?(?:em|i)>}{*}g;
$html =~ s{<br\s*/?>}{  \n}g;
$html =~ s{<dt\b[^>]*>(.*?)</dt>\s*<dd\b[^>]*>(.*?)</dd>}{"\n- **" . limpiar($1) . ":** " . limpiar($2)}gse;
$html =~ s{</?dl\b[^>]*>}{\n\n}g;
$html =~ s{<ol\b[^>]*>(.*?)</ol>}{lista($1, 1)}gse;
$html =~ s{<ul\b[^>]*>(.*?)</ul>}{lista($1, 0)}gse;
$html =~ s{</?(?:p|div|section|header|figure|li)\b[^>]*>}{\n\n}g;
$html =~ s{<[^>]+>}{}g;

$html =~ s{&lt;}{<}g;
$html =~ s{&gt;}{>}g;
$html =~ s{&quot;}{"}g;
$html =~ s{&#(\d+);}{chr($1)}ge;
$html =~ s{&#x([0-9a-fA-F]+);}{chr(hex $1)}ge;
$html =~ s{&nbsp;}{ }g;
$html =~ s{&amp;}{&}g;

$html =~ s{[ \t]+\n}{ sprintf("%s\n", $& =~ /^  / ? '  ' : '') }ge;
$html =~ s{^[ \t]+}{}mg;
$html =~ s{\n{3,}}{\n\n}g;
$html =~ s{^\s+|\s+$}{}g;

print "$html\n";

sub enlace {
  my ($url) = @_;
  return $url if $url =~ m{^(?:https?:|mailto:)};
  return "$base$url";
}

sub tabla {
  my ($contenido) = @_;
  my @filas;
  while ($contenido =~ m{<tr\b[^>]*>(.*?)</tr>}gs) {
    my $fila = $1;
    my @celdas = $fila =~ m{<t[dh]\b[^>]*>(.*?)</t[dh]>}gs;
    push @filas, '| ' . join(' | ', @celdas) . ' |';
  }
  return '' unless @filas;
  my $columnas = () = $filas[0] =~ /\|/g;
  splice @filas, 1, 0, '|' . (' --- |' x ($columnas - 1));
  return "\n\n" . join("\n", @filas) . "\n\n";
}

sub lista {
  my ($contenido, $numerada) = @_;
  my @elementos = $contenido =~ m{<li\b[^>]*>(.*?)</li>}gs;
  my $i = 0;
  my @lineas = map { $i++; ($numerada ? "$i." : '-') . ' ' . limpiar($_) } @elementos;
  return "\n\n" . join("\n", @lineas) . "\n\n";
}

sub limpiar {
  my ($texto) = @_;
  $texto =~ s{</?(?:p|div)\b[^>]*>}{ }g;
  $texto =~ s{\s+}{ }g;
  $texto =~ s{^\s+|\s+$}{}g;
  return $texto;
}

sub imagen {
  my ($atributos) = @_;
  my ($src) = $atributos =~ /\bsrc="([^"]*)"/;
  my ($alt) = $atributos =~ /\balt="([^"]*)"/;
  return '' if !defined $src || $src =~ /^data:/;
  return "\n\n![" . ($alt // '') . "](" . enlace($src) . ")\n\n";
}
