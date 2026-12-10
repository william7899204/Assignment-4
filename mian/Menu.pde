class Menu{
  float x=120;
  float y=130;
  void display(){
      rect(0,0,400,400);
      fill(255); 
      rect(x,y,8,60);              
      rect(x+8,y,12,8);          
      rect(x+8,y+26,12,8);     
      arc(x+20,y+17,24,34, -HALF_PI, HALF_PI); 
      rect(x+42,y,8,60);         
      rect(x+42,y+52,32,8);    
      rect(x+84,y+10,8,50);    
      rect(x+110,y+10,8,50);   
      rect(x+92,y,18,8);         
      rect(x+92,y+28,18,8);    
      rect(x+128,y,8,28);       
      rect(x+152,y,8,28);        
      rect(x+128,y+24,32,8);   
      rect(x+140,y+32,8,28);
  }
}
