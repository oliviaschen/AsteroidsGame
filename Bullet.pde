class Bullet extends Floater
{
  public Bullet(Spaceship theShip, double wingOffset) // displacement 
  {
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();

    myXspeed = theShip.getXSpeed();
    myYspeed = theShip.getYSpeed();
    
    myPointDirection = theShip.getDirection();
    
    double radians = 
      myPointDirection * Math.PI / 180.0;
      
     myCenterX +=
       wingOffset *
       Math.cos(radians + Math.PI/2);
       
      myCenterY +=
        wingOffset *
        Math.sin(radians + Math.PI/2);
        
        accelerate(6.0);
        //println(theShip.getDirection());
  }
  
  public double getDirection()
  {
    return myPointDirection;
  }


  public void show()
  {
    fill(255,0,0);
    stroke(255,0,0);
    strokeWeight(6);
    
    double radians = myPointDirection * Math.PI /180.0;

    //ellipse(
    line(
      (float)myCenterX,
      (float)myCenterY,
      (float)(myCenterX - 10*Math.cos(radians)),
      (float)(myCenterY - 10*Math.sin(radians))
      );
    fill(255,180,180);
    strokeWeight(2);
    
    line(
      (float)myCenterX,
      (float)myCenterY,
      (float)(myCenterX - 10*Math.cos(radians)),
      (float)(myCenterY - 10*Math.sin(radians))
    );
  }

  public double getX()
  {
    return myCenterX;
  }

  public double getY()
  {
    return myCenterY;
  }
  
}
