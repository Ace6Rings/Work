class Alien{
  private int x;
  private int y;
  private int type;
  private int life;
  private boolean alive;
  
  public Alien (int _life, int _x, int _y){ 
    x     = _x;
    y     = _y;
    life  = _life;
    alive = true;
  }
  public Alien (int _x, int _y){
    x     = _x;
    y     = _y;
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
  Projectile shoot(int speed){
    return new Projectile(x, y, speed);
  }
  
}
