class AlienArmy{
  Alien[][] enemies;
  int x;
  int y;
  int w;
  int h;
  int direction;
  
  int left = 0;
  int right = 1;
  
  public AlienArmy(int x, int y, int w, int h, int row, int col){
    this.enemies = new Alien[row][col];
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.direction = right;
    
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j] = new Alien (x + (i * (w / enemies.length)), y + (j * (h / enemies[i].length)));
      }
    }
  }
  
  
  
  public void display(){
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j].display();
      }  
    }
  }
  
  public void moveRight(){
    this.x += 5;
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j].moveRight();
      }  
    }
  }
  
  public void moveLeft(){
    this.x -= 5;
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j].moveLeft();
      }  
    }
  }
  
  public void moveDown(){
    this.y += 5;
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j].moveDown();
      }  
    }
  }
  
  public void move(){
    boolean hitRight = direction == right && x + w >= width - 20;
    boolean hitLeft  = direction == left && x <= 20;
    if (hitRight || hitLeft){
      moveDown();
      if(this.direction == right){
        this.direction = left;
      }
      else if(this.direction == left){
        this.direction = right;
      }
    }
    else if(direction == left){
      this.moveLeft();
    }
    else if(direction == right){
      this.moveRight();
    }
  }
}
