class Projectile {
  private int x;
  private int y;
  private int h;
  private int w;
  private int speed;
  private boolean hit;
  
  
  
  Projectile (int _x, int _y, int _speed){
    x = _x;
    y = _y;
    w = 4;
    h = 6;
    speed = _speed;
  }
  
  
  boolean hitAlien (Alien[][] aliens) { //type alien and happens to be named alien
   for (int r = 0; r < aliens.length; r++) {
     for (int c = 0; c < aliens[r].length; c ++) {
       Alien alien = aliens[r][c];
       
       if (alien != null &&
           alien.isAlive() &&
           is_hit(alien)) {
             alien.takeDamage();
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
}
