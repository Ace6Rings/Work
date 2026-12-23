class Alien{
  private int x;
  private int y;
  private int h; //width and height of the hitbox
  private int w;
  private int life;
  private boolean alive;
  
  public Alien (int _life, int _x, int _y, int _h, int _w){ 
    x     = _x;
    y     = _y;
    h     = _h;
    w     = _w;
    life  = _life;
    alive = true;
  }
  public Alien (int _x, int _y){
    x     = _x;
    y     = _y;
    h     = 30; //set hitbox width and height as the model width and height
    w     = 40;
    life  = 1;
    alive = true;
  }
  //methods
  
  int getX () {
    return x; 
  }
  
  int getY() {
    return y;
  }
  int getH() {
    return h;
  }
  int getW() {
    return w;
  }
  boolean isAlive() {
    return alive;
  }
  void move(int dx, int dy){
    x = x + dx;
    y = y + dy;
  }
  
  void takeDamage() {
    life--;
  }
  int getLife() {
    return life;
  }
  void kill(){
    alive = false;
  }   
  Projectile shoot(int speed) {
    return new Projectile(x + w / 2, y + h, speed);
  }
  void display () { //hit box and the actual alien is different
    // Green body
  fill(0, 200, 0);
  rect(x, y, 40, 30);

  // Red eyes
  fill(255, 0, 0);
  rect(x + 8, y + 8, 6, 6);
  rect(x + 26, y + 8, 6, 6);

  // White face
  fill(255);
  rect(x + 13, y + 20, 4, 3);  // left dot
  rect(x + 18, y + 22, 4, 2);  // flat middle
  rect(x + 23, y + 20, 4, 3);  // right dot
  }
}
