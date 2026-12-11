class Soldier{
  float HPbar = 30;
  PVector position;
  PVector velocity;
  // Constructor takes starting X position and horizontal speed (+1 or -1)
  Soldier() {
    position = new PVector(20, 320);
    velocity = new PVector(1, 0);
  }
  void display(){
    //FRIENDLY SOLDIER SHAPE AND COLOR
    fill(255);
    ellipseMode(CENTER);
    ellipse(position.x,position.y-10,20,20);
    ellipse(position.x+20,position.y,5,5);
    rect(position.x+20,position.y-20,5,40);
    fill(255,222,89);
    beginShape();
    vertex(position.x-7, position.y);   
    vertex(position.x+7, position.y);     
    vertex(position.x+15, position.y+20);
    vertex(position.x-15, position.y+20);
    endShape(CLOSE);
    //HEATH BAR
    fill(0,191,99);
    rect(position.x-15, position.y-30, HPbar,5);
  }
  //SOLDIER MOVEMENT
  void movement(){
    position.add(velocity);
  }
  void enemydisplay(){
    //ENEMYSOLDIER SHAPE AND COLOR
    fill(255);
    ellipseMode(CENTER);
    ellipse(position.x,position.y-10,20,20);
    ellipse(position.x-20,position.y,5,5);
    rect(position.x-20,position.y-20,5,40);
    fill(107,31,173);
    beginShape();
    vertex(position.x-7, position.y);   
    vertex(position.x+7, position.y);     
    vertex(position.x+15, position.y+20);
    vertex(position.x-15, position.y+20);
    endShape(CLOSE);
    //HEATH BAR
    fill(0,191,99);
    rect(position.x-15, position.y-30, HPbar,5);
  }
  
  void enemymovement() {
    position.sub(velocity); // Moves left (-1) without flipping velocity every frame
  }
}
