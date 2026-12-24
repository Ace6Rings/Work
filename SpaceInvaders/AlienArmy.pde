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
        enemies[i][j] = new Alien(x + j * (w / col), y + i * (h / row));
      }
    }
  }

  public void display(){
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        if(enemies[i][j].isAlive()){
          enemies[i][j].display();
        }
      }
    }
  }

  public void move(){
    boolean hitRight = direction == right && x + w >= width - 20;
    boolean hitLeft = direction == left && x <= 20;
    int dx = 0;
    int dy = 0;
    if(hitRight || hitLeft){
      dy = 10;
      direction = direction == right ? left : right;
    }
    else if(direction == left){
      dx = -2;
    }
    else{
      dx = 2;
    }
    x += dx;
    y += dy;
    for(int i = 0; i < enemies.length; i++){
      for(int j = 0; j < enemies[i].length; j++){
        enemies[i][j].move(dx, dy);
      }
    }
  }
}
