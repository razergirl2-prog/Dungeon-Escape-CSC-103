class Obstacle {
  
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
  
  PImage walls;
  PImage spikes;
  
  
  
  //constructor
  Obstacle (int startX, int startY, int startW, int startH) {
    
    x = startX;
    y = startY;
    w = startW;
    h = startH;
    
    walls = loadImage("wallSprite.png");
    spikes = loadImage("spikes.png");
    //spikes.resize(50,50);
    
    xReset = startX;
    yReset = startY;
    
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
    
    
  }
  
  
  //functions
  
  void renderRightWall(Obstacle anObstacle) {
    //rectMode(CENTER);
    //noStroke();
    //fill(255,0,0);
    //rect(x,y,w,h);
    
    imageMode(CENTER);
    image(walls, anObstacle.x - 175,y);
    
  }
  
  void renderLeftWall(Obstacle anObstacle) {
    imageMode(CENTER);
    image(walls, anObstacle.x,y);
  }
  
  void renderSpikes() {
    
    image(spikes, x,y);
    
  }
  
  void collide(Player aPlayer) {
      //left side collision
    if (aPlayer.top <= bottom &&
        aPlayer.bottom >= top &&
        aPlayer.left <= left &&
        aPlayer.right > left) {
      aPlayer.isMovingRight = false;
      aPlayer.x = left - aPlayer.w/2;
    }
    
      //right side collision
    if (aPlayer.top <= bottom &&
        aPlayer.bottom >= top &&
        aPlayer.left < right &&
        aPlayer.right >= right) {
      aPlayer.isMovingLeft = false;
      aPlayer.x = right + aPlayer.w/2;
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
  
  void playerDeath(Player aPlayer) {
    //for spikes
     //top side collision
    if (aPlayer.top <= top &&
        aPlayer.bottom > top &&
        aPlayer.left <= right &&
        aPlayer.right >= left) {
      
      aPlayer.isPlayerDead = true;
    }
    
    else {
      aPlayer.isPlayerDead = false;
    }
    
  }
  
  
  void reset() {
    x = xReset;
    y = yReset;
  }
  
  
}
