Ship ship;
AlienArmy army;
ArrayList shots;
ArrayList enemyShots;
int score;
boolean leftPressed;
boolean rightPressed;
boolean gameOver;
boolean won;

void setup(){
  size(600, 600);
  resetGame();
}

void resetGame(){
  ship = new Ship(3, width / 2 - 20, height - 50, 20, 40);
  army = new AlienArmy(80, 60, 400, 150, 3, 8);
  shots = new ArrayList();
  enemyShots = new ArrayList();
  score = 0;
  leftPressed = false;
  rightPressed = false;
  gameOver = false;
  won = false;
}

void draw(){
  background(0);
  if(!gameOver && !won){
    if(leftPressed && ship.getX() > 0){
      ship.move(-5, 0);
    }
    if(rightPressed && ship.getX() + ship.getW() < width){
      ship.move(5, 0);
    }
    if(frameCount % 3 == 0){
      army.move();
    }
    if(frameCount % 60 == 0){
      ArrayList alive = new ArrayList();
      for(int i = 0; i < army.enemies.length; i++){
        for(int j = 0; j < army.enemies[i].length; j++){
          Alien alien = army.enemies[i][j];
          if(alien.isAlive()){
            alive.add(alien);
          }
        }
      }
      if(alive.size() > 0){
        enemyShots.add(((Alien)alive.get((int)random(alive.size()))).shoot(4));
      }
    }
    for(int i = shots.size() - 1; i >= 0; i--){
      Projectile shot = (Projectile)shots.get(i);
      shot.move();
      if(shot.hitAlien(army.enemies)){
        score++;
        shots.remove(i);
      }
      else if(shot.offScreen()){
        shots.remove(i);
      }
    }
    for(int i = enemyShots.size() - 1; i >= 0; i--){
      Projectile shot = (Projectile)enemyShots.get(i);
      shot.move();
      if(shot.hitShip(ship)){
        ship.takeDamage();
        enemyShots.remove(i);
      }
      else if(shot.offScreen()){
        enemyShots.remove(i);
      }
    }
    int remaining = 0;
    for(int i = 0; i < army.enemies.length; i++){
      for(int j = 0; j < army.enemies[i].length; j++){
        Alien alien = army.enemies[i][j];
        if(alien.isAlive()){
          remaining++;
          if(alien.getY() + alien.getH() >= ship.getY()){
            gameOver = true;
          }
        }
      }
    }
    if(!ship.isAlive()){
      gameOver = true;
    }
    if(remaining == 0){
      won = true;
    }
  }
  army.display();
  ship.display();
  for(Object item : shots){
    Projectile shot = (Projectile)item;
    shot.display();
  }
  for(Object item : enemyShots){
    Projectile shot = (Projectile)item;
    shot.display();
  }
  fill(255);
  textSize(16);
  text("Score: " + score + "   Lives: " + ship.getLife(), 10, 20);
  if(gameOver || won){
    textSize(24);
    if(gameOver){
      text("Game over - press R to reset", 130, height / 2);
    }
    else{
      text("You win - press R to reset", 130, height / 2);
    }
  }
}

void keyPressed(){
  if(key == 'a' || key == 'A') leftPressed = true;
  if(key == 'd' || key == 'D') rightPressed = true;
  if(key == 'r' || key == 'R') resetGame();
}

void keyReleased(){
  if(key == 'a' || key == 'A') leftPressed = false;
  if(key == 'd' || key == 'D') rightPressed = false;
}

void mousePressed(){
  if(mouseButton == LEFT && !gameOver && !won){
    shots.add(ship.shoot(-8));
  }
}
