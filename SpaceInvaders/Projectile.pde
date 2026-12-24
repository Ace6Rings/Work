class Projectile {
  private int x;
  private int y;
  private int h;
  private int w;
  private int speed;

  Projectile (int _x, int _y, int _speed){
    x = _x;
    y = _y;
    w = 4;
    h = 6;
    speed = _speed;
  }

  void move(){
    y += speed;
  }

  void display(){
    fill(255);
    rect(x, y, w, h);
  }

  boolean offScreen(){
    return y + h < 0 || y > height;
  }

  boolean hitAlien (Alien[][] aliens) {
    for (int r = 0; r < aliens.length; r++) {
      for (int c = 0; c < aliens[r].length; c++) {
        Alien alien = aliens[r][c];
        if (alien != null && alien.isAlive() && is_hit(alien)) {
          alien.takeDamage();
          if(alien.getLife() <= 0){
            alien.kill();
          }
          return true;
        }
      }
    }
    return false;
  }

  boolean is_hit (Alien alien) {
    return x < alien.getX() + alien.getW() &&
           x + w > alien.getX() &&
           y < alien.getY() + alien.getH() &&
           y + h > alien.getY();
  }

  boolean hitShip (Ship ship) {
    return x < ship.getX() + ship.getW() &&
           x + w > ship.getX() &&
           y < ship.getY() + ship.getH() &&
           y + h > ship.getY();
  }
}
