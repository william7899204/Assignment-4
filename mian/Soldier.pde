class Soldier{
  float HPbar = 30;
  float x = 20;
  float y = 320;
  PVector position;
  PVector velocity;
  boolean isEnemy = false;
  Soldier(){
    position = new PVector(x,y);
    velocity = new PVector(1, 0);
    //if (U == true){
    //  isEnemy = true;
    //}else{
    //  isEnemy = false;
    //}
  }
  void display(){
    //SOLDIER SHAPE AND COLOR
    fill(255);
    ellipseMode(CENTER);
    ellipse(position.x,position.y-10,20,20);
    ellipse(position.x+20,position.y,5,5);
    rect(position.x+20,position.y-20,5,40);
    if (isEnemy == false){
      fill(107,31,173);
    }else{
      fill(255,222,89);
    }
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
}
