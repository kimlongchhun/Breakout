void keyPressed() {
  if (key == 'd' || key == 'D') dkey = true;
  if (key == 'a' || key == 'A') akey = true;
  if (keyCode == LEFT) leftkey = true;
  if (keyCode == RIGHT) rightkey = true;
}

void keyReleased() {
  if (key == 'd' || key == 'D') dkey = false;
  if (key == 'a' || key == 'A') akey = false;
  if (keyCode == LEFT) leftkey = false;
  if (keyCode == RIGHT) rightkey = false;
}
