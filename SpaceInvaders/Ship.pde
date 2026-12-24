class Ship{
  private int x;
  private int y;
  private int h; //width and height of the hitbox
  private int w;
  private int life;
  private boolean alive;
  
  public Ship (int _life, int _x, int _y, int _h, int _w){ 
    x     = _x;
    y     = _y;
    h     = _h;
    w     = _w;
    life  = _life;
    alive = true;
  }
  public Ship (int _x, int _y){
    x     = _x;
    y     = _y;
    h     = 20; //set hitbox width and height as the model width and height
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
    if (life <= 0) {
      alive = false;
    }
  }
  int getLife() {
    return life;
  }
  void kill(){
    alive = false;
  }   
  Projectile shoot(int speed){
    return new Projectile(x + w / 2 , y, speed);
  }
  
  void display() {
    // grey ship body
    fill(150);
    rect(x, y, 40, 20);

    // blue window
    fill(0, 150, 255);
    rect(x + 15, y + 5, 10, 8);

    // black guns
    fill(0);
    rect(x + 5, y - 8, 5, 8);
    rect(x + 30, y - 8, 5, 8);
}
}
