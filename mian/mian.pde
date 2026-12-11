
//DECLEAR THE BUTTON CLASS
Buttom B;
//DECLEAR THE MENU CLASS
Menu M;
//DECLEAR THE SOLDIER CLASS
Soldier s;
//CREAT THE ARRYLIST FOR BOTH SPAWN THE FRIENDLY SOLDIER AND THE ENEMY SOLDIER
ArrayList<Soldier> friendlysoldier = new ArrayList<Soldier>();
ArrayList<Soldier> enemysoldiers = new ArrayList<Soldier>();
//SET UP THE PLAYER SCORE
float score = 100;
//SETTING VARABLE FOR THE GAME START AND END STATE
boolean GameEnd = true;
void setup(){
  //MAKING OBJECT FOR BUTTON
  B = new Buttom();
  //MAKING OBJECT FOR MENU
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
  //SPAWN FRIENDLY SOLDIERS
  for (int i =friendlysoldier.size()-1; i>=0; i--) {
    Soldier currentSoldier  = friendlysoldier.get(i);
    currentSoldier.display();
    currentSoldier.movement();
     if (currentSoldier.position.x==380){
    GameEnd = true;
    }
  }
  //SPAWN ENEMY SOLDIER
  for (int i=enemysoldiers.size()-1; i>=0; i--) {
    Soldier currentenemy= enemysoldiers.get(i);
    currentenemy.enemydisplay();
    currentenemy.enemymovement();
    if (currentenemy.position.x==20){
    GameEnd = true;
    }
  }
  //YELLOW CASTLE
  fill(255);
  ellipseMode(CENTER);
  ellipse(40,185-10,20,20);
  ellipse(40+20,185,5,5);
  rect(40+20,185-20,5,40);
  fill(255,222,89);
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
  //TOTAL SCORE DISPLAY
  fill(0);
  text("SCORE:"+score, 10,30);
  //RESET THE GAME WHEN GAME IS OVER
  if(GameEnd == true){
    M.display();
    score = 100;
    for(int i=0;i < enemysoldiers.size(); i++ ){
      enemysoldiers.remove(i);
    }
    for(int i=0;i < friendlysoldier.size(); i++ ){
      friendlysoldier.remove(i);
    }
  }
  //DISPLAY THE ENEMYSOLDIERS
  if(GameEnd == false && random(1,100)>=99.5) {
    Soldier enemy = new Soldier();
    enemy.position.x = 380; 
    enemysoldiers.add(enemy);
  }
  //COLLISION BETWEEN SOLDIER
  for(int i = friendlysoldier.size()-1; i>=0; i--){
    Soldier f = friendlysoldier.get(i);
    for (int j = enemysoldiers.size() - 1; j >= 0; j--) {
      Soldier e = enemysoldiers.get(j);
    if (abs(f.position.x - e.position.x) <= 20) {
       //SOLDIER KNOCK BACK AFTER HITTING EACH OTHER
       f.position.x= f.position.x-15; 
       e.position.x= e.position.x+15;
       f.HPbar = f.HPbar -10;
       e.HPbar = e.HPbar -11;
      }
      //
      if (e.HPbar <= 0) {
        enemysoldiers.remove(j);
        score = score + 60;
      }
      if (f.HPbar <= 0) {
        friendlysoldier.remove(i);
    }
    }
  }
}
//CHECK IF THE BUTTON IS PRESSED 
void mousePressed(){
   GameEnd=false;
  if(mouseX>=20 && mouseX<=60 && mouseY>=350 && mouseY<= 390 && score >= 50){
    //CREAT NEW SOLDIER EVERY TIME THE BUTTON IS CLICKED
    Soldier friendly = new Soldier();
    friendlysoldier.add(friendly); 
    score = score - 50;
  }
}
