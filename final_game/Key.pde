class Key {
  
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
  
  PImage gameKey;
  
  PImage[] keyFrames;
  Animation keyAnimation;

    //booleans
  boolean isGrabbed;
  
  //constructor
  Key (int startX, int startY) {
    
    x = startX;
    y = startY;
    w = 25;
    h = 25;
    
    gameKey = loadImage("keySprite0.png");
    gameKey.resize(50,50);
    
    keyFrames = new PImage[4];
    for (int i = 0; i < 4; i++) {
      keyFrames[i] = loadImage("keySprite" + i + ".png");
    }
    
  keyAnimation = new Animation(keyFrames, 0.05, 1);
    
    xReset = startX;
    yReset = startY;
    
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
    
    isGrabbed = false;
    
    
  }
  
  //functions
  
  void render() {
    //rectMode(CENTER);
    //noStroke();
    //fill(#FFFF0A);
    //rect(x,y,w,h);
    
    //image(gameKey, x,y);
    keyAnimation.display(x,y);
    
  }
  
  
  void spawnPoint(Platform aPlatform) {
    if(isGrabbed == false){
    x = aPlatform.x;
    y = aPlatform.y - h;
    
    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;
    
    keyAnimation.isAnimating = true;
    }
  }
  
  
  void keyGrab(Player aPlayer) {
    
    if(aPlayer.x >= left && aPlayer.x <= right) {
      
      if(aPlayer.y >= y - h/2 && aPlayer.y <= y + h/2){
      isGrabbed = true;
      keyAnimation.isAnimating = false;
      }
    }
    
  }
  
  
  void carry(Player aPlayer) {
    if (isGrabbed == true) {
      x = aPlayer.x - w;
      y = aPlayer.y;
    }
    
  }
  
  
  void keyReset() {
    isGrabbed = false;
    x = xReset;
    y = yReset;
  }
  

}
