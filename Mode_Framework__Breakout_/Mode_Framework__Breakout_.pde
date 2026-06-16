//Kimlong Chhun
// Breakout


//Color Pallete
color midnight   = #1E293B;
color slate      = #334155;
color mint       = #A7F3D0;
color cream      = #FEF3C7;
color lavender   = #C4B5FD;
color periwinkle = #A5B4FC;
color sky        = #93C5FD;
color aqua       = #67E8F9;
color peach      = #FDBA74;
color white      = #F8FAFC;

//Mode Framework
int tempx, tempy;
int mode;
final int INTRO = 1;
final int GAME = 2;
final int GAMEOVER = 3;
int lives;
float brickd;
int n;
//Paddle and Ball Variables (entity variables)
float leftx, lefty, leftd; //paddles
float ballx, bally, balld; //ball
float vx, vy;

//Keyboard Variables + Boolean
boolean dkey, akey, leftkey, rightkey;

//Scoring
int score;

//Brick Variables
int[] x;
int[] y;



void setup() {
  size (900, 900);
  mode = INTRO;

  //Initialize paddles
  leftx = width/2;
  lefty = 900;
  leftd = 150;

  //Initialize ball
  ballx = width/2;
  bally = height/2;
  balld = 30;

  //Initialize Keyboard
  dkey = akey = leftkey = rightkey = false;

  vx = random(-5, 5);
  vy = random(3, 6);

  lives = 3;

  //Set up Array of Bricks
  n = 6;
  x = new int[n];
  y = new int [n];
  x[0] = 150;  y[0] = 100;
x[1] = 250;  y[1] = 100;
x[2] = 350;  y[2] = 100;
x[3] = 450;  y[3] = 100;
x[4] = 550;  y[4] = 100;
x[5] = 650;  y[5] = 100;




  brickd = 35;
}

void draw() {
  if (mode == INTRO) {
    intro();
  } else if (mode == GAME) {
    game();
  } else if (mode == GAMEOVER) {
    gameover();
  } else {
    println("Mode error: " + mode);
  }
}
