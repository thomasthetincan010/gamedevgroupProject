// [Jonah White]

UI ui;
Boolean start, W, A, S, D;
char screen = 'M';
Button[] buttons = new Button[4];
Button btnPlay, btnSettings, btnCredits, btnBack, btnPause, btnMainMenu;

ArrayList<Upgrade> upgradeChoices = new ArrayList<Upgrade>();
Player p1;
Enemy e1;

ArrayList<Projectile> projectiles = new ArrayList<Projectile>();
Timer eDist;
Timer upgradeTimer;

void setup() {
  size(1920, 950);
  start = false;
  D = false;
  A = false;
  S = false;
  W = false;

  btnPlay = new Button(200, 350, 400, 150, 400, 421, "a");
  btnSettings = new Button(265, 550, 250, 50, 390, 570, "a");
  btnBack = new Button(250, 785, 200, 75, 250, 785, "a");
  btnCredits = new Button(280, 650, 200, 50, 385, 680, "a");
  btnPause = new Button(10, 10, 80, 80, 50, 50, "a");
  btnMainMenu = new Button(245, 525, 300, 60, 395, 555, "a");

  p1 = new Player();
  e1 = new Enemy(50, 50);
  ui = new UI();
  eDist = new Timer(5000);
  eDist.start();
e1.attack(p1,ui);

  upgradeTimer = new Timer(30000);
  upgradeTimer.start();
}

void draw() {
  switch (screen) {
  case 'M':
    startscreen();
    break;
  case 'S':
     settingscreen();
    break;
  case 'C':
    // creditscreen();
    break;
  case 'P':
    levelDraw();
    break;
  case 'R':
    // pausescreen();
    break;
  case 'D':
//Will Comstock
    // deathscreen();
label(" you have died in your attempt to raid the crypt");
    break;
  }
}

void startscreen() {
  background(#010031);
  // image(background, 0, 0);
  // image(title, 150, 70);
  fill(#080027);
  textAlign(CENTER, CENTER);
  textMode(CENTER);
  textSize(70);
  btnPlay.display();
  btnSettings.display();
  btnCredits.display();
  btnSettings.hover();
  btnCredits.hover();
  btnPlay.hover();
}

void mousePressed() {
  switch (screen) {
  case 'M':
    if (btnPlay.clicked()) {
      screen = 'P';
    } else if (btnSettings.clicked()) {
      screen = 'S';
    } else if (btnCredits.clicked()) {
      screen = 'C';
    }
    break;

  case 'S':
    if (btnBack.clicked()) {
      screen = 'M';
    }
    break;

  case 'C':
    if (btnBack.clicked()) {
      screen = 'M';
    }
    break;

  case 'P':
    if (btnPause.clicked()) {
      screen = 'R';
      break;
    }

    // Check clicks on upgrade choice cards if open
    if (!upgradeChoices.isEmpty()) {
      for (int i = upgradeChoices.size() - 1; i >= 0; i--) {
        Upgrade u = upgradeChoices.get(i);
        if (u.checkClick()) {
          upgradeChoices.clear();
          upgradeTimer.start(); // Start cooldown for the next upgrade wave
          break;
        }
      }
    }
    break;

  case 'R':
    if (btnMainMenu.clicked()) {
      screen = 'M';
    }
    break;
  }
  println("screen: " + screen);
}

void levelDraw() {
  background(200);
  p1.display();
  p1.move();
  e1.display();
  ui.display();
  e1.move(p1);
  // e1.attack(ui, p1);

  if (upgradeChoices.isEmpty() && upgradeTimer.isFinished()) {
    openUpgradeMenu();
  }

  // Smooth Movement
  if (W) {
    p1.y = p1.y - p1.speed;
  }
  if (S) {
    p1.y = p1.y + p1.speed;
  }
  if (A) {
    p1.x = p1.x - p1.speed;
  }
  if (D) {
    p1.x = p1.x + p1.speed;
  }

  if (eDist.isFinished()) {
    float angle = atan2(p1.y - e1.y, p1.x - e1.x);
    projectiles.add(new Projectile(e1.x, e1.y, angle));
    eDist.start();
  }

  for (int i = projectiles.size() - 1; i >= 0; i--) {
    Projectile p = projectiles.get(i);
    p.display();
    p.move();
    if (p.isHit(p1)) {
      projectiles.remove(i);
      ui.Health -= 1;
    }
  }

  // Draw upgrade choice cards on top of the level
  if (!upgradeChoices.isEmpty()) {
    drawUpgradeMenu();
  }
}

void openUpgradeMenu() {
  upgradeChoices.clear();
  char[] options = {'a', 'b', 'c'};
  int spacing = 150;
  int startX = width / 2 - spacing;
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
  background(100);
  btnBack.display();
}

void keyPressed() {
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
  if (mouseButton == LEFT) {
  }
  if (mouseButton == RIGHT) {
  }
}
//WillComstock
boolean updatep1(){
  if(p1.health ==0){
    screen = 'D';
    return true;
  } else{
    return false;
}
}//Will Comstock
void label(String message) {
  fill(95);
  text(message, 1000,80);
}
