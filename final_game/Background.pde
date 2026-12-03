class Background {
  
  int x;
  int y;
  
  int xReset;
  
  PImage background;
  
  
  Background(int startX, int startY) {
    
    x = startX;
    y = startY;
    
    xReset = startX;
    
    background = loadImage("levelBackground.png");
    
  }
  
  
  void render() {
    image(background, x,y);
  }
  
  void movement(Player aPlayer) {
    
    if(aPlayer.isMovingRight == true) {
      x -= aPlayer.pSpeed;
    }
    
    if(aPlayer.isMovingLeft == true) {
      x += aPlayer.pSpeed;
    }
    
  }
  
  void reset() {
    x = xReset;
  }
  
  
}
