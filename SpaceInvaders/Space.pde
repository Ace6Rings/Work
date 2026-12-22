class Space{
  int[][] space;
  
  public Space(){
    space = new int[224][256];
  }
  
  public void display(){
    for (int i = 0; i < space.length; i++){
      for (int j = 0; j < space[i].length; j++){
        if (space[i][j] == 0){
          fill(0);
        }
        else{
          fill(255);
        }
        square(i * (width / space.length), j * (height / space[i].length), width / space.length);
      }
    }
  }
}
