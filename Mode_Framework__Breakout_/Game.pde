void game() {
  background(peach);

  //Bricks
  int i = 0;
  while ( i < n) {
    circle(x[i], y[i], brickd);
    i=i+1;
  }



  //Paddle
  circle(leftx, lefty, leftd);
  if (dkey == true) leftx = leftx + 6;
  if (akey == true) leftx = leftx - 6;
  if (rightkey == true) leftx = leftx + 6;
  if (leftkey == true) leftx = leftx - 6;

  //Ball
  circle(ballx, bally, balld);
  ballx += vx;
  bally += vy;

  //Bounce of Wall
  if (bally <= balld/2) {
    vy *= -1;
  }
  if (ballx <= balld/2 || ballx >= width - balld/2) {
    vx *= -1;
  }
  //Paddle Bounce
  float dL = dist(ballx, bally, leftx, lefty);

  if (dL <= balld/2 + leftd/2) {
    vx = (ballx - leftx) / 15;
    vy = (bally - lefty) / 15;
    vx *= 2;
    vy *= 2;
  }

  //Lives
  if (bally > height) {
    lives--;
    ballx = width/2;
    bally = height/2;
    vx = random(-5, 5);
    vy = random(3, 6);
  }
  fill(0);
  textSize(20);
  text("Lives: " + lives, 50, 30);
  if (lives == 0) {
    mode = GAMEOVER;
  }
}

void gameClicks() {
}
