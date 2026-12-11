ArrayList<Soldier> soldiers = new ArrayList<Soldier>();
Buttom B;
Menu M;
float score = 100;
boolean GameEnd = true;
void setup(){
  B = new Buttom();
  M = new Menu();
  size(400,400);
}

void draw(){
  background(135, 206, 235);
  //GROUND
  fill(0,191,99);
  strokeWeight(2.5);
  rect(0,340,400,60);
  //BUTTOM DISPLAY
  B.display();
  for (Soldier s : soldiers) {
    s.display();
    s.movement();
  }
  //YELLOW CASTLE
  fill(255);
  ellipseMode(CENTER);
  ellipse(40,185-10,20,20);
  ellipse(40+20,185,5,5);
  rect(40+20,185-20,5,40);
  fill(107,31,173);
  beginShape();
  vertex(40-7, 185);   
  vertex(40+7, 185);     
  vertex(40+15, 185+20);
  vertex(40-15, 185+20);
  endShape(CLOSE);
  fill(200,209,217);
  rect(0,230,50,110);
  beginShape();
  vertex(0, 200);   
  vertex(70, 200);     
  vertex(50, 230);
  vertex(0, 230);
  endShape(CLOSE);
  rect(10,183,14,17);
  rect(30,183,14,17);
  rect(50,183,14,17);
  //PURPLE CASTLE
  rect(340,230,58,110);
  fill(237,203,246);
  beginShape();
  vertex(320, 230);   
  vertex(398, 160);     
  vertex(398, 230);
  endShape(CLOSE);
  fill(107,31,173);
  rect(350,250,5,20);
  rect(363,263,5,20);
  rect(376,276,5,20);
  rect(389,289,5,20);
  //TOTAL SCORE
  fill(0);
  text("SCORE:"+score, 10,30);
  if(GameEnd == true){
    M.display();
    score = 100;
  }
}
//CHECK IF THE BUTTON IS PRESSED 
void mousePressed(){
  GameEnd = false;
  if(mouseX>=20 && mouseX<=60 && mouseY>=350 && mouseY<= 390 && score >= 50){
  Soldier s = new Soldier();
  soldiers.add(s);
  score = score - 50;
  }
}
