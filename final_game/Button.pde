class Button {
  
  //vars
  int x;
  int y;
  int w;
  int h;
  
  int xReset;
  int yReset;
  
  int c;
  
  boolean isRendered;
  
  //constructor
  Button(int startX, int startY, int startW, int startH, color startC) {
    x = startX;
    y = startY;
    w = startW;
    h = startH;
    
    xReset = startX;
    yReset = startY;
    
    c = startC;
  }

  //main functions
  void render() {
    rectMode(CENTER);
    noStroke();
    fill(c);
    rect(x,y,w,h);
  }
  
  void render2() {
    rectMode(CENTER);
    noStroke();
    noFill();
  }

  boolean isPressed() {
    if (mouseX > x - w/2 && mouseX < x + w/2
      && mouseY > y - h/2 && mouseY < y + h/2) {
      return true;
    } 
    else {
      return false;
    }
  }
  
  void menu(Button aButton) {
    textSize(35);
    fill(42);
    text("Menu", aButton.x, aButton.y + 10);
  }
  
  void movement(Player aPlayer) {
    if (aPlayer.isMovingRight == true) {
      x -= aPlayer.pSpeed;
    }

    if (aPlayer.isMovingLeft == true) {
      x += aPlayer.pSpeed;
    }
  }
  
  void reset() {
    x = xReset;
    y = yReset;
  }
  
  
  
}
