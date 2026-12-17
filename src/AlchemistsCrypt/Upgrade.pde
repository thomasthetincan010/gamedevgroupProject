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
    type = upgradeType;
    cost = upgradeCost;

    if (type == 'a') {
      name = "Health";
      description = "Gives +1 Health.\nCost: " + cost + " pts";
      icon = loadImage("UpgradeA.png");
    } else if (type == 'b') {
      name = "Speed";
      description = "Gives +2 Player Speed.\nCost: " + cost + " pts";
      icon = loadImage("UpgradeB.png");
    } else if (type == 'c') {
      name = "Spell";
      description = "Gambler's Risk: Good or Bad?\nCost: " + cost + " pts";
      icon = loadImage("UpgradeC.png");
    } else if (type == 'n') {
      name = "Return to Game";
      description = "Temporary: Return to Game";
      icon = loadImage("Upgradeno.png");
    }

    if (icon != null) {
      w = icon.width;
      h = icon.height;
    } else {
      w = 120;
      h = 160;
    }
  }

  void display() {
    if (isClicked) return;

    pushStyle();

    imageMode(CENTER);
    if (icon != null) {
      image(icon, x, y);
    }

    boolean isHovered = (mouseX > x - w/2 && mouseX < x + w/2 && mouseY > y - h/2 && mouseY < y + h/2);

    if (isHovered) {
      int boxW = 180;
      int boxH = 90;
      int boxX = mouseX + 15;
      int boxY = mouseY + 15;

      if (boxX + boxW > width) {
        boxX = mouseX - boxW - 15;
      }

      fill(20, 20, 30, 240);
      stroke(150);
      strokeWeight(1);
      rectMode(CORNER);
      rect(boxX, boxY, boxW, boxH, 5);

      fill(255, 215, 0);
      textAlign(LEFT, TOP);
      textSize(12);
      text(name.toUpperCase(), boxX + 8, boxY + 10);

      fill(220);
      textSize(11);
      text(description, boxX + 8, boxY + 25);
    }

    if (NEP == true) {
      fill(#8c997d);
      textSize(30);
      textAlign(CENTER, CENTER);
      text("Not enough points!", width / 2, 200);
    }

    popStyle();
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
