class Bullet extends Floater{
  public Bullet(Spaceship ship){
    myCenterX = ship.getCenterX();
    myCenterY = ship.getCenterY();
    myXspeed = ship.getXSpeed();
    myYspeed = ship.getYSpeed();
    myPointDirection = ship.getPointDirection();

    accelerate(15.0);
  }

  public void move(){
    myCenterX += myXspeed;
    myCenterY += myYspeed;
  }

  public void show(){
    float angle = (float)Math.atan2(myYspeed, myXspeed);
    float endX = (float)myCenterX + 6 * (float)Math.cos(angle);
    float endY = (float)myCenterY + 6 * (float)Math.sin(angle);
    float startX = (float)myCenterX - 6 * (float)Math.cos(angle);
    float startY = (float)myCenterY - 6 * (float)Math.sin(angle);

    stroke(80, 180, 170);
    strokeWeight(2);
    line(startX, startY, endX, endY);
  }

  public double getCenterX(){
    return myCenterX;
  }

  public double getCenterY(){
    return myCenterY;
  }
}
