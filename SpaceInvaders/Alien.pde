class Alien{
  private int x;
  private int y;
  private int type;
  private boolean alive;
  
  public Alien (int _type, int _x, int _y){ //js delete this if we dont do alien types
    x     = _x;
    y     = _y;
    type  = _type;
    alive = true;
  }
  public Alien (int _x, int _y){
    x     = _x;
    y     = _y;
    // type will js be default. if u dont want a type js kill the instance variable
    alive = true;
  }
  //methods
  
  int getX () {
   return x; 
  }
  
  int getY() {
    return y;
  }
  void moveRight() {
    x++;
  }
  
  void moveLeft() {
    x--;
  }
  
  
    
    
}
