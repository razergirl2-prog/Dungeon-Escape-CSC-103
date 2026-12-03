class Goal {

  //vars
  int x;
  int y;
  int w;
  int h;

  int xReset;
  int yReset;

  //hitbox
  int left;
  int right;
  int top;
  int bottom;
  
  PImage portal;
  
  PImage[] portalFrames;
  Animation portalAnimation;

  boolean isWinning;

  //constructor
  Goal (int startX, int startY) {

    x = startX;
    y = startY;
    w = 100;
    h = 100;
    
    portal = loadImage("portalSprite0.png");
    
    portalFrames = new PImage[4];
    for (int i = 0; i < 4; i++) {
      portalFrames[i] = loadImage("portalSprite" + i + ".png");
    }
    
    portalAnimation = new Animation(portalFrames, 0.1, 1);

    xReset = startX;
    yReset = startY;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    isWinning = false;
  }

  //functions
  void render() {
    //rectMode(CENTER);
    //noStroke();
    //fill(0, 0, 255);
    //rect(x, y, w, h);
    
    //image(portal, x, y - h/4);
    portalAnimation.display(x, y - h/4);
    portalAnimation.isAnimating = true;
    
  }

  void ending(Player aPlayer, Key aKey) {
    if (aKey.isGrabbed == true) {
      render();
      collide(aPlayer, aKey);
      movement(aPlayer);
    }
  }

  void collide(Player aPlayer, Key aKey) {
    //left side collision
    if (aPlayer.top <= bottom &&
      aPlayer.bottom >= top &&
      aPlayer.left <= left &&
      aPlayer.right > left) {
      aPlayer.isMovingRight = false;
      aPlayer.x = left - aPlayer.w/2;

      if (aKey.isGrabbed == true) {
        isWinning = true;
      }
    } 
    else if (aPlayer.top <= top &&
      aPlayer.bottom > top &&
      aPlayer.left <= right &&
      aPlayer.right >= left) {
      aPlayer.isMovingRight = false;
      aPlayer.isMovingLeft = false;

      if (aKey.isGrabbed == true) {
        isWinning = true;
      }
    } 
    else {
      isWinning = false;
    }
  }

  void movement(Player aPlayer) {

    if (aPlayer.isMovingRight == true) {
      x -= aPlayer.pSpeed;
    }

    if (aPlayer.isMovingLeft == true) {
      x += aPlayer.pSpeed;
    }

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
  }

  void reset() {
    isWinning = false;

    x = xReset;
    y = yReset;
  }
}
