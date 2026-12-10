void setup(){
  size(400,400);
  background(135, 206, 235);
}

void draw(){
  //GROUND
  fill(0,191,99);
  strokeWeight(2.5);
  rect(0,340,400,60);
  //YELLOW CASTLE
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
  //CLOUD
  //drawCloud(70,30.25);
  //drawCloud(315.5,115.5);
}

//void drawCloud(float x, float y) {
//   noStroke();
//  fill(255);
//  ellipse(x-41.5,y+13.0,25,25); 
//  ellipse(x-28.0,y-4.5,24,24); 
//  ellipse(x,y-3.5,44,44); 
//  ellipse(x+26.0,y,28,28);
//  ellipse(x+41.5,y+13.0,25,25); 
//  rect(x-41.5,y+0.5,83,25);
//}
