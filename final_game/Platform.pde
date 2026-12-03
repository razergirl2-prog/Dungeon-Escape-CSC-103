class Platform {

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
  
  PImage platforms;



  //constuctor
  Platform(int startX, int startY) {

    x = startX;
    y = startY;
    w = 150;
    h = 20;
    
    platforms = loadImage("platformSprite.png");
    
    xReset = startX;
    yReset = startY;

    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
  }


  //functions
  
  void render() {
    //fill(255);
    //rectMode(CENTER);
    //rect(x, y, w, h);
    
    image(platforms, x,y);
    platforms.resize(150,45);
    
  }


  void collision(Player aPlayer) {
    if (left < aPlayer.right &&
        right > aPlayer.left &&
        top < aPlayer.bottom &&
        bottom > aPlayer.top) {

      aPlayer.isFalling = false;
      aPlayer.y = y - h/2 - aPlayer.h/2;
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
    x = xReset;
    y = yReset;
    
  }
  
}
