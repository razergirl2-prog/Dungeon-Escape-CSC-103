//global
//audio
import processing.sound.*;

//sounds
SoundFile jump;
SoundFile background;
SoundFile keyGrabSound;
SoundFile enterPortal;
SoundFile completion;
SoundFile death;
SoundFile click;


//class objects
Player p1;
PImage pC0;
PImage pC1;
PImage pC2;
PImage pC3;
PImage pC4;

//background
Background back1;
Background back2;
Background back3;
Background back4;
Background back5;
Background back6;

ArrayList<Background> backList;

//platforms
  //level 1 plats
Platform platL1a;
Platform platL1b;
Platform platL1c;

ArrayList<Platform> platformList1;

  //level 2 plats
Platform platL2a;
Platform platL2b;
Platform platL2c;
Platform platL2e;
  //^^key platform^^
Platform platL2f;
Platform platL2g;

ArrayList<Platform> platformList2;

  //level 3 plats
Platform platL3a;
Platform platL3b;
Platform platL3c;
  //^^key platform^^
Platform platL3d;
Platform platL3e;
Platform platL3f;
Platform platL3g;
Platform platL3h;

ArrayList<Platform> platformList3;

//level boundaries
Obstacle wall1;
Obstacle wall2;
ArrayList<Obstacle> wallList1;

Obstacle wall3;
ArrayList<Obstacle> wallList2;

Obstacle wall4;
ArrayList<Obstacle> wallList3;

//spikes
  //start on L2 for increasing difficulty
Obstacle spikeL2a;
Obstacle spikeL2b;
Obstacle spikeL2c;
Obstacle spikeL2d;
Obstacle spikeL2e;

ArrayList<Obstacle> spikeListL2;

  //L3
Obstacle spikeL3a;
Obstacle spikeL3b;
Obstacle spikeL3c;
Obstacle spikeL3d;
Obstacle spikeL3e;
Obstacle spikeL3f;
Obstacle spikeL3g;
Obstacle spikeL3h;
Obstacle spikeL3i;
Obstacle spikeL3j;
Obstacle spikeL3k;
Obstacle spikeL3l;

ArrayList<Obstacle> spikeListL3;

//keys
Key k1;
Key k2;
Key k3;

//goals
Goal g1;
Goal g2;
Goal g3;

//buttons
  //main menu
Button b1;
Button b2;
Button b3;
ArrayList<Button> buttonList;
  //menu button
Button b4;
  //quit button
Button b5;
  //player customization
Button bC;
Button bC1;
Button bC2;
Button bC3;
Button bC4;
Button b1b;
ArrayList<Button> playerList;
  //level selection
Button bL1;
Button bL2;
Button bL3;
ArrayList<Button> levelList;

  //L1 Tutorial text 'boxes'
Button bT1;
Button bT2;
Button bT3;
ArrayList<Button> textList;

//state
int state = 0;

boolean k1PlayedOnce = false;
boolean k2PlayedOnce = false;
boolean k3PlayedOnce = false;

boolean completionPlayedOnce = false;


void setup() {
  size(1200, 600, P2D);

  //initialize
  
  //sounds
  background = new SoundFile(this, "backgroundSound.wav");
  jump = new SoundFile(this, "slimeJump.wav");
  keyGrabSound = new SoundFile(this, "keySound.wav");
  enterPortal = new SoundFile(this, "portalSound.wav");
  completion = new SoundFile(this, "gameComplete.wav");
  death = new SoundFile(this, "deathSound.wav");
  click = new SoundFile(this, "buttonClick.wav");
  
  
  //images
  imageMode(CENTER);
  pC0 = loadImage("blackSlime0.png");
    pC0.resize(125,125);
  pC1 = loadImage("redSlime0.png");
    pC1.resize(125,125);
  pC2 = loadImage("purpleSlime0.png");
    pC2.resize(125,125);
  pC3 = loadImage("blueSlime0.png");
    pC3.resize(125,125);
  pC4 = loadImage("greenSlime0.png");
    pC4.resize(125,125);

  //player
  p1 = new Player(200, 500, 50, 50);
  
  //background
  back1 = new Background(300, height/2);
  back2 = new Background(900, height/2);
  back3 = new Background(1500, height/2);
  back4 = new Background(2100, height/2);
  back5 = new Background(2700, height/2);
  back6 = new Background(3300, height/2);
  
  backList = new ArrayList<Background>();
  backList.add(back1);
  backList.add(back2);
  backList.add(back3);
  backList.add(back4);
  backList.add(back5);
  backList.add(back6);

  //platforms
    //L1
  platL1a = new Platform(500, 425);
  platL1b = new Platform(700, 300);
  platL1c = new Platform(1000, 250);

  platformList1 = new ArrayList<Platform>();
  platformList1.add(platL1a);
  platformList1.add(platL1b);
  platformList1.add(platL1c);
  
     //L2 
  platL2a = new Platform(800, 425);
  platL2b = new Platform(1000, 290);
  platL2c = new Platform(1400, 310);
  platL2e = new Platform(1700, 200);
  platL2f = new Platform(2250, 275);
  platL2g = new Platform(1950, 380);

  platformList2 = new ArrayList<Platform>();
  platformList2.add(platL2a);
  platformList2.add(platL2b);
  platformList2.add(platL2c);
  platformList2.add(platL2e);
  platformList2.add(platL2f);
  platformList2.add(platL2g);

      //L3
  platL3a = new Platform(650, 400);
  platL3b = new Platform(975, 320);
  platL3c = new Platform(1300, 230);
  platL3d = new Platform(1525, 300);
  platL3e = new Platform(1890, 200);
  platL3f = new Platform(2050, 425);
  platL3g = new Platform(2255, 275);
  
  platformList3 = new ArrayList<Platform>();
  platformList3.add(platL3a);
  platformList3.add(platL3b);
  platformList3.add(platL3c);
  platformList3.add(platL3d);
  platformList3.add(platL3e);
  platformList3.add(platL3f);
  platformList3.add(platL3g);

  //obstacles
    //level boundaries
      //L1
  wall1 = new Obstacle(-50, height/2, 350, height);
  wall2 = new Obstacle(2100, height/2, 700, height);
  
  wallList1 = new ArrayList<Obstacle>();
  wallList1.add(wall1);
  wallList1.add(wall2);
      //L2
  wall3 = new Obstacle(3200, height/2, 700, height);
  
  wallList2 = new ArrayList<Obstacle>();
  wallList2.add(wall1);
  wallList2.add(wall3);
      //L3
  wall4 = new Obstacle(3450,height/2, 700,height);
  
  wallList3 = new ArrayList<Obstacle>();
  wallList3.add(wall1);
  wallList3.add(wall4);
  
    //spikes
      //L2
  spikeL2a = new Obstacle(1150,475, 50,50);
  spikeL2b = new Obstacle(1235,475, 50,50);
  spikeL2c = new Obstacle(2215,475, 50,50);
  spikeL2d = new Obstacle(2300,475, 50,50);
  spikeL2e = new Obstacle(2385,475, 50,50);
  
  spikeListL2 = new ArrayList<Obstacle>();
  spikeListL2.add(spikeL2a);
  spikeListL2.add(spikeL2b);
  spikeListL2.add(spikeL2c);
  spikeListL2.add(spikeL2d);
  spikeListL2.add(spikeL2e);
  
    //L3
  spikeL3a = new Obstacle(platL3d.x, platL3d.y - 38, 50,50);
  //spikeL3b = new Obstacle(platL3d.x + 30, platL3d.y - 35, 50,50);
  spikeL3c = new Obstacle(1140,475, 50,50);
  spikeL3d = new Obstacle(1225,475, 50,50);
  spikeL3f = new Obstacle(1310,475, 50,50);
  spikeL3g = new Obstacle(1755,475, 50,50);
  spikeL3h = new Obstacle(1670,475, 50,50);
  spikeL3i = new Obstacle(2355,475, 50,50);
  spikeL3j = new Obstacle(2440,475, 50,50);
  spikeL3k = new Obstacle(2525,475, 50,50);
  spikeL3l = new Obstacle(2610, 475, 50,50);
  
  spikeListL3 = new ArrayList<Obstacle>();
  spikeListL3.add(spikeL3a);
  //spikeListL3.add(spikeL3b);
  spikeListL3.add(spikeL3c);
  spikeListL3.add(spikeL3d);
  spikeListL3.add(spikeL3f);
  spikeListL3.add(spikeL3g);
  spikeListL3.add(spikeL3h);
  spikeListL3.add(spikeL3i);
  spikeListL3.add(spikeL3j);
  spikeListL3.add(spikeL3k);
  spikeListL3.add(spikeL3l);

  //key
  k1 = new Key(width, height/2);
  k2 = new Key(width, height/2);
  k3 = new Key(width, height/2);

  //goal
  g1 = new Goal(800, 450);
  g2 = new Goal(1200, 450);
  g3 = new Goal(1300, 450);

  //buttons
  //start screen
  b1 = new Button(width/2, 250, 250, 75, #EAE8E8);
  b2 = new Button(width/2, 350, 250, 75, #EAE8E8);
  b3 = new Button(width/2, 450, 250, 75, #EAE8E8);
  buttonList = new ArrayList<Button>();
  buttonList.add(b1);
  buttonList.add(b2);
  buttonList.add(b3);

  //menu and quit
  b4 = new Button(75, 50, 100, 50, #EAE8E8);
  b5 = new Button(width-100, 50, 125, 75, #EAE8E8);

  //player cusomization
  bC = new Button(150, height/2, 100, 100, color(42));
  bC1 = new Button(312, height/2, 100, 100, color(255,0,0));
  bC2 = new Button(475, height/2, 100, 100, color(200,0,200));
  bC3 = new Button(638, height/2, 100, 100, color(0,0,255));
  bC4 = new Button(800, height/2, 100, 100, color(0,255,0));
  b1b = new Button(width/2, 380, 185, 50, #EAE8E8);
  playerList = new ArrayList<Button>();
  playerList.add(bC);
  playerList.add(bC1);
  playerList.add(bC2);
  playerList.add(bC3);
  playerList.add(bC4);

  //level selection
  bL1 = new Button(180, 250, 150, 150, color(255));
  bL2 = new Button(480, 250, 150, 150, color(255));
  bL3 = new Button(780, 250, 150, 150, color(255));
  levelList = new ArrayList<Button>();
  levelList.add(bL1);
  levelList.add(bL2);
  levelList.add(bL3);
  
  //text boxes
  bT1 = new Button(250, height/2, 50,50, 42);
  bT2 = new Button(platL1c.x, platL1c.y - 75, 50,50, 42);
  bT3 = new Button(wall2.x - 550, g1.y - 175, 50,50, 42);
  
  textList = new ArrayList<Button>();
  textList.add(bT1);
  textList.add(bT2);
  textList.add(bT3);
  
  
}


void draw() {
  background(#D1CACA);
  

  
  switch (state) {

    //main menu
  case 0:
    
    //background
    makeBackground();
    
    //buttons
    for (Button aButton : buttonList) {
      aButton.render();
    }

    //main text
    textSize(75);
    textAlign(CENTER);
    fill(255);
    text("Dungeon Escape", width/2, 150);

    //button text
    textSize(60);
    fill(42);
    text("Start", b1.x, b1.y + 20);
    text("Levels", b2.x, b2.y + 20);
    text("Player", b3.x, b3.y + 18);

    quitButton();

    break;

    //level 1
  case 1:
  
    makeLevel1();
    
    if (background.isPlaying() == false) {
      background.play();
    }
    
    for (Button aButton : textList) {
      aButton.render2();
      aButton.movement(p1);
    }
    
    textSize(25);
    textAlign(CENTER);
    fill(255);
    text("Use 'a' & 'd' to move", bT1.x + 25, bT1.y);
    text("Use 'w' to jump", bT1.x + 25, bT1.y + 25);
    text("Grab the key!", bT2.x, bT2.y);
    text("Enter the portal", bT3.x, bT3.y);
    text("to continue", bT3.x, bT3.y + 25);
    
    menuButton();

    break;

    //level 2
  case 2:

    makeLevel2();
    
    if (background.isPlaying() == false) {
      background.play();
    }
    
    textSize(25);
    textAlign(CENTER);
    fill(255);
    text("Avoid the spikes!", bT1.x + 25, bT1.y);
    
    menuButton();

    break;

    //level 3
  case 3:

    makeLevel3();
    
    if (background.isPlaying() == false) {
      background.play();
    }

    menuButton();

    break;

    //level selection
  case 4:
    
    makeBackground();
    
    background.stop();
    
    textSize(75);
    textAlign(CENTER);
    fill(255);
    text("Level Selection", width/2, 75);

    menuButton();

    for (Button aButton : levelList) {
      aButton.render();
    }

    //button text
    textSize(100);
    fill(42);
    text("1", bL1.x, bL1.y + 30);
    text("2", bL2.x, bL2.y + 30);
    text("3", bL3.x, bL3.y + 30);

    break;

    //player customization
  case 5:
    
    makeBackground();
    
    background.stop();
    
    textSize(60);
    textAlign(CENTER);
    fill(255);
    text("Player Customization", width/2, 75);
    
    textSize(40);
    text("Choose Your Slime", width/2, 200);

    menuButton();

    for (Button aButton : playerList) {
      aButton.render2();
      //use player images for buttons
    }
    
    image(pC0, bC.x, bC.y);
    image(pC1, bC1.x, bC.y);
    image(pC2, bC2.x, bC2.y);
    image(pC3, bC3.x, bC2.y);
    image(pC4, bC4.x, bC4.y);
    
    b1b.render();
    textSize(50);
    fill(42);
    text("Start", b1b.x, b1b.y + 15);

    break;
    
    //congrats screen
  case 6:
    
    makeBackground();
    
    background.stop();
    
    if (completion.isPlaying() == false) {
      if (completionPlayedOnce == false) {
      completion.play();
      completionPlayedOnce = true;
      }
    }
    
    textSize(200);
    textAlign(CENTER);
    fill(255);
    text("Congrats!", width/2, 250);
    textSize(100);
    text("You have escaped", width/2, 400);
    
    menuButton();
    
    break;
  }
}


void keyPressed() {
  if (key == 'a') {
    p1.isMovingLeft = true;
  }
  if (key == 'd') {
    p1.isMovingRight = true;
  }
  if (key == 'w' && p1.isJumping == false && p1.isFalling == false) {
    jump.play();

    p1.isJumping = true;
    p1.yMax = p1.y - p1.jumpHeight;
    
    p1.slimeAnimation.isAnimating = true;
    
  }
}


void keyReleased() {
  if (key == 'a') {
    p1.isMovingLeft = false;
  }
  if (key == 'd') {
    p1.isMovingRight = false;
  }
}


void mousePressed() {
    //start = level 1\\
  if (b1.isPressed() == true && state == 0) {
    click.play();
    state = 1;
    resetL1();
  }
    //\\
    
    //level selector\\
  if (b2.isPressed() == true && state == 0) {
    click.play();
    state = 4;
  }
  if (bL1.isPressed() == true && state == 4) {
    click.play();
    state = 1;
    resetL1();
  }
  if (bL2.isPressed() == true && state == 4) {
    click.play();
    state = 2;
    resetL2();
  }
  if (bL3.isPressed() == true && state == 4) {
    click.play();
    state = 3;
    resetL3();
  }
    //\\

    //player customization\\
  if (b3.isPressed() == true && state == 0) {
    click.play();
    state = 5;
  }
  if (bC.isPressed() == true && state == 5) {
    click.play();
    p1.pC = p1.pC0;
    p1.slimeAnimation = p1.blackAnimation;
  }
  if (bC1.isPressed() == true && state == 5) {
    click.play();
    p1.pC = p1.pC1;
    p1.slimeAnimation = p1.redAnimation;
  }
  if (bC2.isPressed() == true && state == 5) {
    click.play();
    p1.pC = p1.pC2;
    p1.slimeAnimation = p1.purpleAnimation;
  }
  if (bC3.isPressed() == true && state == 5) {
    click.play();
    p1.pC = p1.pC3;
    p1.slimeAnimation = p1.blueAnimation;
  }
  if (bC4.isPressed() == true && state == 5) {
    click.play();
    p1.pC = p1.pC4;
    p1.slimeAnimation = p1.greenAnimation;
  }
  
  if (b1b.isPressed() == true && state == 5) {
    click.play();
    state = 1;
  }
    //\\

    //menu\\
  if (b4.isPressed() == true) {
    background.pause();
    click.play();
    state = 0;
    completionPlayedOnce = false;
  }
    //\\
    
    //quit\\
  if (b5.isPressed() == true && state == 0) {
    exit();
  }
    //\\
}

//minimizing functions

  //player\\
void makePlayer() {
  p1.render();
  p1.move();
  p1.jump();
  p1.fall();
  p1.maxJump();
  p1.land();
}
  //\\

  //keys\\
void makeL1Key() {
  k1.render();
  k1.spawnPoint(platL1c);
  k1.keyGrab(p1);
  k1.carry(p1);
  
  if (k1.isGrabbed == true) {
    if (keyGrabSound.isPlaying() == false) {
      if (k1PlayedOnce == false) {
      keyGrabSound.play();
      k1PlayedOnce = true;
      }
    }
  }
  
}

void makeL2Key() {
  k2.render();
  k2.spawnPoint(platL2e);
  k2.keyGrab(p1);
  k2.carry(p1);
  
  if (k2.isGrabbed == true) {
    if (keyGrabSound.isPlaying() == false) {
      if (k2PlayedOnce == false) {
      keyGrabSound.play();
      k2PlayedOnce = true;
      }
    }
  }
  
}

void makeL3Key() {
  k3.render();
  k3.spawnPoint(platL3e);
  k3.keyGrab(p1);
  k3.carry(p1);
  
  if (k3.isGrabbed == true) {
    if (keyGrabSound.isPlaying() == false) {
      if (k3PlayedOnce == false) {
      keyGrabSound.play();
      k3PlayedOnce = true;
      }
    }
  }
  
}
  //\\

  //buttons\\
void menuButton() {
  b4.render();
  b4.menu(b4);
}

void quitButton() {
  b5.render();
  textSize(50);
  fill(42);
  text("Quit", b5.x, b5.y + 15);
}
  //\\



//level functions
  //background\\
void makeBackground() {
  
  for (Background aBackground : backList) {
    aBackground.render();
    aBackground.movement(p1);
  }
  
}

  //ground & boundaries\\
    //L1
void makeBoundsL1() {
  
  
  fill(#0d121e);
  rect(width/2, height, width, 175);
  //walls
  for (Obstacle anObstacle : wallList1) {
    anObstacle.renderRightWall(wall1);
    anObstacle.renderLeftWall(wall2);
    anObstacle.collide(p1);
    anObstacle.movement(p1);
  }
}
    //L2
void makeBoundsL2() {
  
  
  fill(#0d121e);
  rect(width/2, height, width, 175);
  //walls
  for (Obstacle anObstacle : wallList2) {
    anObstacle.renderRightWall(wall1);
    anObstacle.renderLeftWall(wall3);
    anObstacle.collide(p1);
    anObstacle.movement(p1);
  }
}
    //L3
void makeBoundsL3() {
  
  
  fill(#0d121e);
  rect(width/2, height, width, 175);
  //walls
  for (Obstacle anObstacle : wallList3) {
    anObstacle.renderRightWall(wall1);
    anObstacle.renderLeftWall(wall4);
    anObstacle.collide(p1);
    anObstacle.movement(p1);
  }
}
      //\\


  //Level 1\\
void makeLevel1() {
  
  //background
  makeBackground();
  
  //ground & boundaries
  makeBoundsL1();
  
  //text
  textSize(75);
  textAlign(CENTER);
  fill(255);
  text("Level 1", width/2, 75);
  
  //player
  makePlayer();
  p1.fallOff(platformList1);

  //platforms
    //loop for array
  for (Platform aPlatform : platformList1) {
    aPlatform.render();
    aPlatform.collision(p1);
    aPlatform.movement(p1);
  }
  
  //key & goal
  makeL1Finish();
}

void makeL1Finish() {
  //key
  makeL1Key();

  //goal
  g1.ending(p1,k1);

  if (g1.isWinning == true) {
    enterPortal.play();
    state = 2;
    resetL2();
  }
}

void resetL1() {
  p1.reset();
  k1.keyReset();
  k1PlayedOnce = false;
  g1.reset();
  
  for (Background aBackground : backList) {
    aBackground.reset();
  }
  
  for (Platform aPlatform : platformList1) {
    aPlatform.reset();
  }
  
  for (Obstacle anObstacle : wallList1) {
    anObstacle.reset();
  }
  
  for (Button aButton : textList) {
    aButton.reset();
  }
    
}
  //\\
  
  
  //Level 2\\
void makeLevel2() {
  
  makeBackground();
  
  makeBoundsL2();
  
  //text
    textSize(75);
    textAlign(CENTER);
    fill(255);
    text("Level 2", width/2, 75);
  
  makePlayer();
  p1.fallOff(platformList2);
  
  bT1.render();
  bT1.movement(p1);
  
  for (Platform aPlatform : platformList2) {
    aPlatform.render();
    aPlatform.collision(p1);
    aPlatform.movement(p1);
  }
  
  for (Obstacle anObstacle : spikeListL2) {
    anObstacle.renderSpikes();
    anObstacle.collide(p1);
    anObstacle.movement(p1);
    anObstacle.playerDeath(p1);
    
    if (p1.isPlayerDead == true) {
      death.play();
      resetL2();
  }
  }
  
  
  
  makeL2Finish();
    
}

void makeL2Finish() {
  makeL2Key();
  
  g2.ending(p1,k2);
  
  if (g2.isWinning == true) {
    enterPortal.play();
    state = 3;
    resetL3();
  }
}

void resetL2() {
  p1.reset();
  k2.keyReset();
  k2PlayedOnce = false;
  g2.reset();
  bT1.reset();
  
  for (Background aBackground : backList) {
    aBackground.reset();
  }
  
  for (Platform aPlatform : platformList2) {
    aPlatform.reset();
  }
  
  for (Obstacle anObstacle : wallList2) {
    anObstacle.reset();
  }
  
  for (Obstacle anObstacle : spikeListL2) {
    anObstacle.reset();
  }
  
}
  //\\


  //Level 3\\
void makeLevel3() {
  
  makeBackground();
  
  makeBoundsL3();
  
  //text
    textSize(75);
    textAlign(CENTER);
    fill(255);
    text("Level 3", width/2, 75);
  
  makePlayer();
  p1.fallOff(platformList3);
  
  for (Platform aPlatform : platformList3) {
    aPlatform.render();
    aPlatform.collision(p1);
    aPlatform.movement(p1);
  }
  
  for (Obstacle anObstacle : spikeListL3) {
    anObstacle.renderSpikes();
    anObstacle.collide(p1);
    anObstacle.movement(p1);
    anObstacle.playerDeath(p1);
    
    if (p1.isPlayerDead == true) {
      death.play();
      resetL3();
  }
  }
  
  makeL3Finish();
    
}

void makeL3Finish() {
  makeL3Key();
  
  g3.ending(p1,k3);
  
  if (g3.isWinning == true) {
    enterPortal.play();
    state = 6;
    resetL1();
  }
}

void resetL3() {
  p1.reset();
  k3.keyReset();
  k3PlayedOnce = false;
  g3.reset();
  
  for (Background aBackground : backList) {
    aBackground.reset();
  }
  
  for (Platform aPlatform : platformList3) {
    aPlatform.reset();
  }
  
  for (Obstacle anObstacle : wallList3) {
    anObstacle.reset();
  }
  
  for (Obstacle anObstacle : spikeListL3) {
    anObstacle.reset();
  }
  
}
  //\\
