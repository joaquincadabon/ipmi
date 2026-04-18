
PImage original;

void setup() {
  size(800, 400);
}

void draw() {
  background(184, 170, 149); // fondo neutro

  // ── LADO IZQUIERDO: imagen original ──────────────────────
  original = loadImage("MonaLisa.jpg");
  image(original, 0, 0, 400, 400);

  // ── LADO DERECHO: recreación con formas primitivas ────────
  // Fondo dividido (paisaje)
  fill(109, 125, 92);
  noStroke();
  rect(400, 0, 200, 400);   // izquierda del fondo
  fill(126, 143, 106);
  rect(600, 0, 200, 400);   // derecha del fondo
  fill(141, 160, 181);
  rect(400, 0, 400, 130);   // cielo

  // Cuerpo / vestimenta
  fill(74, 53, 32);
  rect(490, 240, 80, 160, 10);   // torso
  fill(107, 78, 48);
  rect(480, 255, 20, 80, 5);     // manga izquierda
  rect(560, 255, 20, 80, 5);     // manga derecha

  // Manos entrelazadas
  fill(196, 149, 106);
  noStroke();
  ellipse(510, 345, 50, 20);
  ellipse(555, 345, 44, 20);

  // Cuello
  fill(196, 149, 106);
  rect(519, 205, 30, 42, 4);

  // Cabeza (óvalo)
  fill(196, 149, 106);
  ellipse(534, 175, 84, 100);

  // Cabello
  fill(46, 26, 14);
  ellipse(534, 150, 84, 56);
  rect(490, 150, 14, 75, 6);     // cabello izquierdo
  rect(564, 150, 14, 75, 6);     // cabello derecho

  // Ojos
  fill(255);
  ellipse(513, 168, 18, 12);
  ellipse(555, 168, 18, 12);
  fill(26, 14, 8);
  ellipse(514, 169, 10, 8);
  ellipse(556, 169, 10, 8);

  // Nariz (triángulo)
  fill(176, 112, 80, 150);
  triangle(534, 178, 525, 196, 543, 196);

  // Boca (arco)
  noFill();
  stroke(138, 74, 53);
  strokeWeight(2.5);
  arc(534, 202, 24, 14, 0.1, PI - 0.1);

  // Cejas
  stroke(46, 26, 14);
  strokeWeight(2);
  line(503, 160, 521, 157);
  line(547, 157, 565, 160);

  noLoop(); // imagen estática
}
