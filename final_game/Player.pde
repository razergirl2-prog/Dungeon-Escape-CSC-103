class Player {

  //vars
  int x;
  int y;
  int w;
  int h;

  int xReset;
  int yReset;


  int pSpeed;

  int jumpHeight;
  int yMax;
  int yMin;

  //hitbox
  int left;
  int right;
  int top;
  int bottom;

  //booleans
  boolean isMovingLeft;
  boolean isMovingRight;

  boolean isJumping;
  boolean isFalling;
  
  boolean isPlayerDead;

  //customization
  PImage pC0;
  PImage pC1;
  PImage pC2;
  PImage pC3;
  PImage pC4;
  PImage pC;
  
  PImage[] redSlime;
  PImage[] purpleSlime;
  PImage[] blueSlime;
  PImage[] greenSlime;
  PImage[] blackSlime;

  Animation redAnimation;
  Animation purpleAnimation;
  Animation blueAnimation;
  Animation greenAnimation;
  Animation blackAnimation;
  Animation slimeAnimation;

  //constructor
  Player(int startX, int startY, int startW, int startH) {

    x = startX;
    y = startY;
    w = startW;
    h = startH;

    xReset = startX;
    yReset = startY - h/2;

    pC0 = loadImage("blackSlime0.png");
    pC1 = loadImage("redSlime0.png");
    pC2 = loadImage("purpleSlime0.png");
    pC3 = loadImage("blueSlime0.png");
    pC4 = loadImage("greenSlime0.png");
    
    pC = pC0;
    
    int numSlimeFrames = 8;
  
  redSlime = new PImage[numSlimeFrames];
    for (int i = 0; i < numSlimeFrames; i++) {
      redSlime[i] = loadImage("red" + "Slime" + i + ".png");
    }
    
  redAnimation = new Animation(redSlime, 0.4, 2);
    
   purpleSlime = new PImage[numSlimeFrames];
    for (int i = 0; i < numSlimeFrames; i++) {
      purpleSlime[i] = loadImage("purple" + "Slime" + i + ".png");
    }
    
    purpleAnimation = new Animation(purpleSlime, 0.4, 2);
    
   blueSlime = new PImage[numSlimeFrames];
    for (int i = 0; i < numSlimeFrames; i++) {
      blueSlime[i] = loadImage("blue" + "Slime" + i + ".png");
    }
    
    blueAnimation = new Animation(blueSlime, 0.4, 2);
    
   greenSlime = new PImage[numSlimeFrames];
    for (int i = 0; i < numSlimeFrames; i++) {
      greenSlime[i] = loadImage("green" + "Slime" + i + ".png");
    }
    
    greenAnimation = new Animation(greenSlime, 0.4, 2);
   
   blackSlime = new PImage[numSlimeFrames];
    for (int i = 0; i < numSlimeFrames; i++) {
      blackSlime[i] = loadImage("black" + "Slime" + i + ".png");
    }
    
    blackAnimation = new Animation(blackSlime, 0.4, 2);
    
    slimeAnimation = blackAnimation;

    pSpeed = 10;
    jumpHeight = 125;
    yMax = y - jumpHeight;
    yMin = startY - h/2;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    isMovingLeft = false;
    isMovingRight = false;

    isJumping = false;
    isFalling = false;
    
    isPlayerDead = false;
  }


  //functions

  void render() {
    //noStroke();
    //rectMode(CENTER);
    //rect(x, y, w, h);
    
    //image(pC, x,y);
    slimeAnimation.display(x,y);
  }

  //movement
  void move() {
    //if (isMovingLeft == true && x >= width/6) {
    //  x -= pSpeed/4;
    //}
    //if (isMovingRight == true && x <= 300) {
    //  x += pSpeed/4;
    //}

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
  }

  //jumping
  void jump() {
    if (isJumping == true) {
      y -= pSpeed;
    }
  }

  void fall() {
    if (isFalling == true) {
      y += pSpeed;
    }
  }

  void maxJump() {
    if (y <= yMax) {
      isJumping = false;
      isFalling = true;
    }
  }

  void land() {
    if (y >= yMin) {
      isFalling = false;
      y = yMin;
    }
  }

  void fallOff (ArrayList<Platform> aPlatList) {
    if (isJumping == false && y < yMin) {
      boolean onPlatform = false;

      for (Platform aPlatform : aPlatList) {

        if (top <= aPlatform.bottom &&
          bottom >= aPlatform.top &&
          left <= aPlatform.right &&
          right >= aPlatform.left) {
          onPlatform = true;
          isFalling = false;
        }
      }

      if (onPlatform == false) {
        isFalling = true;
      }
    }
  }

  void reset() {
    x = xReset;
    y = yReset;
  }

  
  

}
