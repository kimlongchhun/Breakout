void intro() {
  background(midnight);
  textAlign(CENTER, CENTER);
  fill(white);

  textSize(80);
  text("WELCOME TO BREAKOUT", width/2, 200);
  text("ARE YOU READY", width/2, 300);
  text("TO HAVE FUN", width/2, 400);
}



void introClicks() {
  mode = GAME;
}
