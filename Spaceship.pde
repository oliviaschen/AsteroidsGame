class Spaceship extends Floater  
{   
    public boolean thrusting = false; 
    private boolean leftCannon = true;
    
    public Spaceship() 
    {
      corners = 6;

      xCorners = new int[]{
        0, 8, 8,
        -8, -8, 0
        
      };

      yCorners = new int[]{
         -20, -5, 10,
        10, -5, -20
      };
       
       
     // xCorners[0] = -8;
      //yCorners[0] = -8;
      //xCorners[1] = 16; 
      //yCorners[1] = 0; 
      //xCorners[2] = -8; 
      //yCorners[2] = 8;
      myColor = color(220,220,220);
      
      myCenterX = width/2;
      myCenterY = height/2;
      
      myXspeed = 0;
      myYspeed = 0;
      
      myPointDirection = 0;
    }
    
    public void hyperspace()
    {
      myCenterX = Math.random() * width;
      myCenterY = Math.random() * height;
      
      myXspeed = 0;
      myYspeed = 0;
      
      myPointDirection = Math.random() *360;
    }
    
    public void stopShip()
    {
      myXspeed = 0;
      myYspeed = 0;
    }
    
    public void show()
    {
      fill(myColor);
      stroke(myColor);
      
      translate((float)myCenterX, (float)myCenterY);
      
      //converts degrees to radians so ship can rotate correctly
      float dRadians = (float)((myPointDirection+90)* (Math.PI/180)); 
      rotate(dRadians);
      
      beginShape();
      for(int nI = 0; nI < corners; nI++)
      {
        vertex(xCorners[nI], yCorners[nI]);
      }
      endShape(CLOSE);
      
      // cockpit
      fill(220);
      ellipse(0,12,10,10);
      
      //nose
      stroke(220);
      strokeWeight(2);
      line(0,0,25,0);

      // left wing
      line(-20,0,-45,0);

     // right wing
     line(20,0,45,0);

    // wing cannons
    //line(-5,-5,25,-18);
    //line(-5,5,25,18);
    line(-15, 5, -10, 20);
    line(15, 5, 10, 20);

    // engine pods
    //rect(-25,-12,10,6);
    //rect(-25,6,10,6);
    rect(-13, 20, 6, 15);
    rect(7, 20, 6, 15);
    
    //laser cannons
    //line(25,-18,40,-26);
    //line(25,18,40,26);
    line(-45,-3,-45,-20);
    line(45,-3,45,-20);
      
      
      
      
      
      
      if(thrusting)
      {
        fill(100, 200, 255);
        stroke(100, 200, 255);
        
       int flame = (int)(Math.random() * 8);

       triangle(
           //-25,-9,-45,5+flame,-25,3
           -10,35,-16,50 + flame,-4,50+flame
       );
       
       triangle(
           //-25,9,-45,5+flame,-25,3
           10, 35, 4, 50+flame, 16, 50+flame
       );
      }
      rotate(-1*dRadians);
      translate(-1*(float)myCenterX, -1*(float)myCenterY);
    }
    
    
    
    public double getX()
    {
      return myCenterX;
    }
    
    public double getY()
    {
      return myCenterY;
    }
    
    public double getXSpeed()
    {
      return myXspeed;
    }
    
    public double getYSpeed()
    {
      return myYspeed;
    }
    
    public double getDirection()
    {
      return myPointDirection;
    }
}
