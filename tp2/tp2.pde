PImage[] imagenes = new PImage[5];
PFont fuente;

int pantallaActual = 0;
int totalPantallas = 5;
boolean presentacionIniciada = false;
boolean presentacionTerminada = false;

// temporizador
int tiempoInicio;
int duracionPantalla = 4000; 

// animacion de texto
float textoY;
float textoOpacidad = 0;
float escalaTexto = 1.0;
boolean subiendo = true;

// Fade entre pantallas
float alphaFade = 255;
boolean haciendoFade = false;
int tiempoFadeInicio = 0;
int duracionFade = 500;


float btnX, btnY, btnW, btnH;

// titulo y textos de cada pantalla
String[] titulos = {
  "MAZINGER Z",
  "EL ROBOT DE ACERO",
  "DR. HELL: EL ENEMIGO",
  "KOJI KABUTO: EL PILOTO",
  "¡MAZINGER Z, EN ACCIÓN!"
};

String[] textos = {
  "El legendario super robot\ncreado por el Dr. Juzo Kabuto.\n¡Invencible y eterno!",
  "Construido con Súper Aleación Z,\nel metal mas resistente del mundo.\n¡Nada puede detenerlo!",
  "El malvado Dr. Hell y sus\nBestias Mecánicas amenazan\ncon dominar el mundo.",
  "El valiente Koji Kabuto pilotea\nMazinger Z desde el Hover Pilder.\n¡El heroe de la humanidad!",
  "Rayo Tifon... ¡Puños Fuera!\nMazinger Z protegera\nla paz del mundo para siempre."
};

// ============================================
void setup() {
  size(640, 480);
  
  
  fuente = createFont("Arial Bold", 28, true);
  textFont(fuente);
  
 
  imagenes[0] = loadImage("mazinger_portada.jpg");   // imagen portada
  imagenes[1] = loadImage("mazinger_robot.jpg");      // imagen robot
  imagenes[2] = loadImage("mazinger_drHell.jpg");     // imagen Dr. Hell
  imagenes[3] = loadImage("mazinger_koji.jpg");       // imagen Koji
  imagenes[4] = loadImage("mazinger_accion.jpg");     // imagen acción
  
  // boton
  btnW = 200;
  btnH = 50;
  btnX = width/2 - btnW/2;
  btnY = height/2 + 80;
  
  reiniciarAnimacion();
}


void draw() {
  background(0);
  
  if (!presentacionIniciada) {
    mostrarPantallaInicio();
  } else if (presentacionTerminada) {
    mostrarPantallaFinal();
  } else {
    mostrarPantalla(pantallaActual);
    animarTexto();
    verificarTiempo();
    
    if (haciendoFade) {
      aplicarFade();
    }
  }
}


// pantalla de inicio
void mostrarPantallaInicio() {
  
  if (imagenes[0] != null) {
    tint(255, 180);
    image(imagenes[0], 0, 0, width, height);
    noTint();
  } else {
    background(10, 10, 40);
  }
  
  
  fill(0, 0, 0, 120);
  rect(0, 0, width, height);
  
  // titulo animado
  float pulso = sin(frameCount * 0.05) * 10;
  
  fill(255, 50, 50);
  textAlign(CENTER, CENTER);
  textSize(52 + pulso * 0.3);
  text("MAZINGER Z", width/2, height/2 - 80);
  
  fill(255, 200, 0);
  textSize(18);
  text("Una presentación epica del\nsuper robot de acero", width/2, height/2 - 10);
  
  // Boton INICIAR
  dibujarBoton(btnX, btnY, btnW, btnH, "▶  INICIAR", color(180, 0, 0), color(255, 80, 80));
}


// pantalla final
void mostrarPantallaFinal() {
  background(10, 10, 40);
  
  float pulso = sin(frameCount * 0.05) * 15;
  
  fill(255, 50, 50);
  textAlign(CENTER, CENTER);
  textSize(40 + pulso * 0.2);
  text("¡FIN DE LA PRESENTACIÓN!", width/2, height/2 - 100);
  
  fill(255, 200, 0);
  textSize(20);
  text("Mazinger Z siempre defendera\nla paz del mundo.", width/2, height/2 - 20);
  
  fill(200, 200, 255);
  textSize(16);
  text("Joaquin Cadabon | Comision 4", width/2, height/2 + 40);
  
  // boton reiniciar
  dibujarBoton(btnX, btnY, btnW, btnH, "↺  REINICIAR", color(0, 100, 180), color(0, 160, 255));
}



void mostrarPantalla(int n) {
  // Imagen de fondo
  if (imagenes[n] != null) {
    image(imagenes[n], 0, 0, width, height);
  } else {
   
    background(20, 20, 60);
    fill(100, 100, 150);
    textAlign(CENTER, CENTER);
    textSize(14);
    text("[ Imagen " + (n+1) + " no encontrada ]\nPoné el archivo en la carpeta data/", width/2, height/2);
  }
  
  // Banda oscura abajo para el texto
  fill(0, 0, 0, 160);
  rect(0, height - 160, width, 160);
  
  
  fill(255, 200, 0, 180);
  textAlign(RIGHT, TOP);
  textSize(14);
  text((n+1) + " / " + totalPantallas, width - 15, 15);
  
  // Título con animación de escala
  textAlign(CENTER, BOTTOM);
  fill(255, 50, 50, textoOpacidad);
  textSize(30 * escalaTexto);
  text(titulos[n], width/2, height - 110 + textoY);
  
  
  fill(255, 240, 200, textoOpacidad);
  textSize(15);
  text(textos[n], width/2, height - 60 + textoY);
  
  // Barra de progreso de tiempo
  float progreso = float(millis() - tiempoInicio) / duracionPantalla;
  progreso = constrain(progreso, 0, 1);
  
  fill(50, 50, 50, 200);
  rect(0, height - 6, width, 6);
  
  fill(255, 50, 50);
  rect(0, height - 6, width * progreso, 6);
}


// animacion del texto
void animarTexto() {
  
  if (textoOpacidad < 255) {
    textoOpacidad += 4;
  }
  
 
  if (subiendo) {
    textoY -= 0.3;
    if (textoY < -8) subiendo = false;
  } else {
    textoY += 0.3;
    if (textoY > 0) subiendo = true;
  }
  
  // Pulso de escala
  escalaTexto = 1.0 + sin(frameCount * 0.04) * 0.03;
}



void verificarTiempo() {
  int tiempoTranscurrido = millis() - tiempoInicio;
  
  if (tiempoTranscurrido >= duracionPantalla && !haciendoFade) {
    haciendoFade = true;
    tiempoFadeInicio = millis();
  }
}


// fade entre pantallas
void aplicarFade() {
  int tiempoFade = millis() - tiempoFadeInicio;
  
  if (tiempoFade < duracionFade) {
    // Fade out
    alphaFade = map(tiempoFade, 0, duracionFade, 0, 255);
  } else {
    // Cambiar pantalla
    pantallaActual++;
    haciendoFade = false;
    alphaFade = 0;
    
    if (pantallaActual >= totalPantallas) {
      presentacionTerminada = true;
    } else {
      reiniciarAnimacion();
    }
  }
  
  fill(0, alphaFade);
  rect(0, 0, width, height);
}


// dibujar boton
void dibujarBoton(float x, float y, float w, float h, String etiqueta, color colorNormal, color colorHover) {
  boolean sobreBton = mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
  
  // Sombra
  fill(0, 0, 0, 100);
  noStroke();
  rect(x + 4, y + 4, w, h, 10);
  
  // Fondo del boton
  if (sobreBton) {
    fill(colorHover);
  } else {
    fill(colorNormal);
  }
  stroke(255, 255, 255, 150);
  strokeWeight(2);
  rect(x, y, w, h, 10);
  noStroke();
  
  // Texto del boton
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(18);
  text(etiqueta, x + w/2, y + h/2);
}


// reiniciar 
void reiniciarAnimacion() {
  tiempoInicio = millis();
  textoOpacidad = 0;
  textoY = 20;
  escalaTexto = 1.0;
  subiendo = true;
}


// click 
void mouseClicked() {
  boolean clickEnBoton = mouseX > btnX && mouseX < btnX + btnW && mouseY > btnY && mouseY < btnY + btnH;
  
  if (!presentacionIniciada && clickEnBoton) {
    // iniciar
    presentacionIniciada = true;
    pantallaActual = 0;
    presentacionTerminada = false;
    reiniciarAnimacion();
  } else if (presentacionTerminada && clickEnBoton) {
    // reiniciar
    presentacionIniciada = true;
    pantallaActual = 0;
    presentacionTerminada = false;
    haciendoFade = false;
    alphaFade = 0;
    reiniciarAnimacion();
  }
}


void mousePressed() {
  
  mouseClicked();
}
