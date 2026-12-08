// [Jonah White]

UI ui;
Boolean start, W, A, S, D;
char screen = 'M';
PImage main,Gamever1, floor;
Button[] buttons = new Button[4];
Button btnPlay, btnSettings, btnCredits, btnBack, btnPause, btnMainMenu,btnEasy,btnHard;
PImage settingsArt;
Upgrade u1;
Player p1;
Enemy e1;
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();
ArrayList<Upgrade> upgradeChoices = new ArrayList<Upgrade>();
Timer eDist;
Timer upgradeTimer;
Timer upgradeTimerAB;
Timer upgradeTimerC;
void setup() {

  size(1600, 1000);
  start = false;
  D= false;
  A= false;
  S= false;
  W= false;
  main = loadImage("Main.png");
  Gamever1 = loadImage("Gameover2.png");
  floor = loadImage("Floor.png");

  btnPlay = new Button(800, 600, 200, 100, 800, 600, "Play");
  btnSettings = new Button (800, 750, 100, 50, 800, 750, "Settings");
  btnBack = new Button(300, 785, 200, 75, 400, 820, "a");
  btnCredits = new Button (280, 650, 200, 50, 385, 680, "a");
  btnPause = new Button (10, 10, 80, 80, 50, 50, "a");
  btnMainMenu = new Button (245, 525, 300, 60, 395, 555, "a");
btnEasy = new Button (1400, 500, 300, 200, 1400, 500, "Easy");
  //btnHard = new Button ():
settingsArt = loadImage("settingsArt.png");

  p1 = new Player();
  e1 = new Enemy(50, 50);
  ui = new UI();
  eDist = new Timer(5000);
  eDist.start();
e1.x = 500;
  e1.y = 500;

upgradeTimerAB = new Timer(int(random(25000, 80000)));
  upgradeTimerAB.start();
  upgradeTimerC = new Timer(int(random(60100, 99010)));
  upgradeTimerC.start();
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

  case 'L':
    //pausescreen();
    break;
  case 'D':
    //deathscreen();
    //text(" you have died in your attempt to raid the crypt", 100, 100);
 background(0,0,0);
image(Gamever1,width/2,height/2);
break;
  }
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
    //if (btnHard.clicked()) {
    //  screen = 'M';
    //  break;
    //}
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
    if (!upgradeChoices.isEmpty()) {
      for (int i = upgradeChoices.size() - 1; i >= 0; i--) {
        Upgrade u = upgradeChoices.get(i);
        if (u.checkClick()) {
          upgradeChoices.clear();
          break;
        }
      }
    }
  case 'R':
    if (btnMainMenu.clicked()) {
      screen = 'M';
      break;
    }
  }
  println("screen:" + screen);
}

void levelDraw() {
  background(#2f332a);

  image(floor, 500, 250);
  image(floor, 1100, 250);
  image(floor, 500, 778);
  image(floor, 1100, 778);

  p1.display();
  p1.move();
  e1.display();
  ui.display();
  e1.move(p1);
  //u1.display();
  e1.attack(p1, ui);

  if (upgradeChoices.isEmpty()) {
    boolean abReady = upgradeTimerAB.isFinished();
    boolean cReady = upgradeTimerC.isFinished();
    if (abReady && cReady) {
      openUpgradeMenu(new char[]{'a', 'b', 'c'});
      upgradeTimerAB = new Timer(int(random(25000, 80000)));
      upgradeTimerAB.start();
      upgradeTimerC = new Timer(int(random(60100, 99010)));
      upgradeTimerC.start();
    } else if (abReady) {
      openUpgradeMenu(new char[]{'a', 'b'});
      upgradeTimerAB = new Timer(int(random(25000, 80000)));
      upgradeTimerAB.start();
    } else if (cReady) {
      openUpgradeMenu(new char[]{'c'});
      upgradeTimerC = new Timer(int(random(60100, 99010)));
      upgradeTimerC.start();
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
if (p.x<0) {projectiles.remove(p);} else 
    if (p.x>1600) {projectiles.remove(p);} else
    if (p.y<0) {projectiles.remove(p);} else
    if (p.y>1000) {projectiles.remove(p);}
  }
   if (!upgradeChoices.isEmpty()) {
    drawUpgradeMenu();
  }
}

void openUpgradeMenu(char[] options) {
  upgradeChoices.clear();
  int spacing = 150;
  int startX = width / 2 - ((options.length - 1) * spacing) / 2;
  int centerY = height / 2;

  for (int i = 0; i < options.length; i++) {
    upgradeChoices.add(new Upgrade(startX + i * spacing, centerY, options[i]));
  }
}

void drawUpgradeMenu() {
  for (Upgrade u : upgradeChoices) {
    u.display();
  }
}
void settingscreen() {
  // Ronan krejci
  background(42,52,114);
  btnBack.display();
  btnEasy.display();
 image(settingsArt, 100, 100);
 fill(1);
 text("Easy", 1500, 600);
 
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


