// [Jonah White]

UI ui;
Boolean start, W, A, S, D;
char screen = 'M';
PImage main, Gameover1, floor;
Button[] buttons = new Button[4];
Button btnPlay, btnSettings, btnCredits, btnBack, btnPause, btnMainMenu, btnEasy, btnHard;
PImage settingsArt;
Upgrade u1;
Player p1;
Enemy e1;
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();
ArrayList<Upgrade> upgradeChoices = new ArrayList<Upgrade>();
Timer eDist, eUpg;

int upgradePoints = 0;
Timer pointTimer;

void setup() {

  size(1600, 1000);
  start = false;
  D= false;
  A= false;
  S= false;
  W= false;
  main = loadImage("Main.png");
  Gameover1 = loadImage("Gameover2.png");
  floor = loadImage("Floor.png");

  btnPlay = new Button(800, 600, 200, 100, 800, 600, "Play");
  btnSettings = new Button (800, 750, 100, 50, 800, 750, "Settings");
  btnBack = new Button(300, 785, 200, 75, 400, 820, "a");
  btnCredits = new Button (280, 650, 200, 50, 385, 680, "a");
  btnPause = new Button (10, 10, 80, 80, 50, 50, "a");
  btnMainMenu = new Button (245, 525, 300, 60, 395, 555, "a");
  btnEasy = new Button (1400, 500, 300, 200, 1400, 500, "Easy");
  settingsArt = loadImage("settingsArt.png");

  p1 = new Player();
  e1 = new Enemy(50, 50);
  ui = new UI();
  eDist = new Timer(5000);
  eDist.start();
  e1.x = 500;
  e1.y = 500;
  eUpg = new Timer(20000);

  pointTimer = new Timer(int(random(500, 5000)));
  pointTimer.start();
}
void draw() {
  switch(screen) {
  case 'M':
    startscreen();
    break;
  case 'S':
    settingscreen();
    break;
  case 'P':
    levelDraw();
    break;
  case 'U':
    upgradeMenuScreen();
    break;
  case 'L':
    //winscreen();
    break;
  case 'D':
    deathscreen();
    break;
  }
}
void deathscreen() {
  background(#2f332a);
  image(Gameover1, width/2, height/2);
}

//Jonah White
void startscreen() {
  //Main menu
  background(#010031);

  image(main, 800, 600);
  //image(title, 150, 70);
  fill(#080027);
  textAlign(CENTER, CENTER);
  textMode(CENTER);
  textSize(70);
  btnPlay.display();
  btnSettings.display();
  //btnCredits.display();
  btnSettings.hover();
  //btnCredits.hover();
  btnPlay.hover();
}

void mousePressed() {
  switch(screen) {
  case 'M':
    if (btnPlay.clicked()) {
      screen = 'P';
      break;
    } else if (btnSettings.clicked()) {
      screen = 'S';
      break;
    } else if (btnCredits.clicked()) {
      screen = 'C';
      break;
    }
  case 'S':
    if (btnBack.clicked()) {
      screen = 'M';
      break;
    }
    if (btnEasy.clicked()) {
      screen = 'M';
      eDist.totalTime = 5000;
      break;
    }
  case 'C':
    if (btnBack.clicked()) {
      screen = 'M';
      break;
    }
  case 'P':
    if (btnPause.clicked()) {
      screen = 'R';
      break;
    }
    if (mouseX > width - 220 && mouseX < width - 20 && mouseY > 20 && mouseY < 70) {
      screen = 'U';
      break;
    }
    break;
  case 'U':
    if (btnBack.clicked()) {
      upgradeChoices.clear();
      screen = 'P';
      break;
    }
    for (int i = upgradeChoices.size() - 1; i >= 0; i--) {
      Upgrade u = upgradeChoices.get(i);
      if (u.checkClick()) {
        if (u.type == 'n') {
          upgradeChoices.clear();
          screen = 'P';
          break;
        }
        break;
      }
    }
    break;
  case 'R':
    if (btnMainMenu.clicked()) {
      screen = 'M';
      break;
    }
  }
  println("screen:" + screen);
}

void Background() {
  background(#2f332a);

  image(floor, 500, 250);
  image(floor, 1100, 250);
  image(floor, 500, 778);
  image(floor, 1100, 778);
}
void levelDraw() {
  Background();

  p1.display();
  p1.move();
  e1.display();
  ui.display();
  e1.move(p1);
  //u1.display();
  e1.attack(p1, ui);

  if (pointTimer.isFinished()) {
    upgradePoints++;
    pointTimer = new Timer(int(random(500, 5000)));
    pointTimer.start();
  }
  if (eUpg.isFinished()) {
    eUpg.start();
    eDist.totalTime -= 100;
    if (eDist.totalTime < 1) {
      eDist.totalTime = 1;
    }
  }

  //Smooth Movement
  if ( W==true ) {
    p1.y = p1.y - p1.speed;
  }
  if ( S==true ) {
    p1.y = p1.y + p1.speed;
  }
  if ( A==true ) {
    p1.x = p1.x - p1.speed;
  }
  if ( D==true ) {
    p1.x = p1.x + p1.speed;
  }


  if (eDist.isFinished()) {
    float angle = atan2(p1.y - e1.y, p1.x - e1.x);
    projectiles.add(new Projectile(e1.x, e1.y, angle));
    eDist.start();
  }
  for (int i =0; i < projectiles.size(); i++) {
    Projectile p = projectiles.get(i);
    p.display();
    p.move();

    if (p.isHit(p1)) {
      projectiles.remove(p);
      ui.Health = ui.Health - 1;
      p1.Hit = true;
    }
    if (p.isOffScreen() == true) {
      projectiles.remove(p);
    }
  }

  fill(0, 100, 200);
  stroke(255);
  strokeWeight(2);
  rectMode(CORNER);
  rect(width - 220, 20, 200, 50, 8);
  
  fill(255);
  textSize(16);
  textAlign(CENTER, CENTER);
  text("SHOP (" + upgradePoints + " pts)", width - 120, 45);
}

void upgradeMenuScreen() {
  background(30, 30, 50);
  
  fill(255, 215, 0);
  textSize(40);
  textAlign(CENTER, TOP);
  text("UPGRADE SHOP", width / 2, 80);
  
  textSize(22);
  text("Available Points: " + upgradePoints, width / 2, 140);
  
  if (upgradeChoices.isEmpty()) {
    int centerX = width / 2;
    int centerY = height / 2;
    
    // Spawn A (15 pts), B (15 pts), C (25 pts), why should skipping cost points?
    upgradeChoices.add(new Upgrade(centerX - 270, centerY, 'a', 15));
    upgradeChoices.add(new Upgrade(centerX - 90,  centerY, 'b', 15));
    upgradeChoices.add(new Upgrade(centerX + 90,  centerY, 'c', 25));
    upgradeChoices.add(new Upgrade(centerX + 270, centerY, 'n', 0));
  }
  
  for (Upgrade u : upgradeChoices) {
    u.display();
  }
  
  btnBack.display();
}

void drawUpgradeMenu() {
  for (Upgrade u : upgradeChoices) {
    u.display();
  }
}

void settingscreen() {
  // Ronan krejci
  background(#2f332a);
  btnBack.display();
  btnEasy.display();
}

void keyPressed() {
  // WASD Movement
  if (key == 'w' || key == 'W') {
    W = true;
  } else if (key == 's' || key == 'S') {
    S = true;
  } else if (key == 'a' || key == 'A') {
    A = true;
  } else if (key == 'd' || key == 'D') {
    D = true;
  }
}
void keyReleased() {
  if (key == 'w' || key == 'W') {
    W = false;
  } else if (key == 's' || key == 'S') {
    S = false;
  } else if (key == 'a' || key == 'A') {
    A = false;
  } else if (key == 'd' || key == 'D') {
    D = false;
  }else if (key == 'q'||key =='Q' ){
    screen = 'U';
  }
}

void mouseClicked() {
  // it checks if clicked or not
  if (u1 != null) {
    u1.checkClick();
  }
  if ( mouseButton == LEFT) {
  }
  if (mouseButton == RIGHT) {
  }
}
//WillComstock

boolean updatep1() {
  if (p1.health <=0) {
    screen = 'D';
    return true;
  } else {
    return false;
  }
}//Will Comstock
void label(String message) {
  fill(95);
  text(message, 1000, 80);
}

void winscreen(){
  loadImage("Winscreen1.png");
}
