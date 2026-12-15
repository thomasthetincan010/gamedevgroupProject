// Thomas Li
class Upgrade {
  int x, y, w, h;
  PImage icon;
  char type;
  String name;
  String description;
  int cost;
  boolean isClicked = false;
  boolean NEP = false;
  Upgrade(int posX, int posY, char upgradeType, int upgradeCost) {
    x = posX;
    y = posY;
    w = 120;
    h = 160;
    type = upgradeType;
    cost = upgradeCost;

    if (type == 'a') {
      name = "Upgrade A";
      description = "Gives +1 Health.\nCost: " + cost + " pts";
      icon = loadImage("UpgradeA.png");
    } else if (type == 'b') {
      name = "Upgrade B";
      description = "Gives +2 Player Speed.\nCost: " + cost + " pts";
      icon = loadImage("UpgradeB.png");
    } else if (type == 'c') {
      name = "Upgrade C";
      description = "Gambler's Risk: Good or Bad?\nCost: " + cost + " pts";
      icon = loadImage("UpgradeC.png");
    } else if (type == 'n') {
      name = "Return to Game";
      description = "Temporary: Return to Game";
      icon = loadImage("UpgradeC.png");
    }
  }

  void display() {
    image(icon, x, y);

    if (isClicked) return;

    pushStyle();

    if (NEP == true) {
      text("Not enough points!", 800, 200);
    }
  }




  boolean checkClick() {
    if (!isClicked && mouseX > x - w/2 && mouseX < x + w/2 && mouseY > y - h/2 && mouseY < y + h/2) {
      if (upgradePoints >= cost) {
        upgradePoints -= cost;
        isClicked = true;
        applyUpgradeEffect();
        NEP = false;
        return true;
      } else {
        fill(#8c997d);
        textSize(100);
        NEP = true;
      }
    }
    return false;
  }

  void applyUpgradeEffect() {
    println("Purchased " + name + " (Type: " + type + ")");
    if (type == 'a') {
      if (ui != null) ui.Health += 1;
    } else if (type == 'b') {
      if (p1 != null) p1.speed += 1;
    } else if (type == 'c') {
      float roll = random(1);
      if (roll > 0.4) {
        if (ui != null) ui.Health += 2;
        if (p1 != null) p1.speed += 4;
      } else {
        println("UNLUCKY!!! Good luck, you'll NEED it!");
        if (ui != null) ui.Health -= 1;
        if (p1 != null) p1.speed -= 2;
      }
    } else if (type == 'n') {
    }
  }
}
