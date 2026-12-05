class Asteroid extends Floater{
  private double rotationSpeed;
  private boolean exploding = false;
  private float[] particleX;
  private float[] particleY;
  private float[] particleSpeedX;
  private float[] particleSpeedY;
  private int particleLife;
  public Asteroid(){
    corners = 10;
    xCorners = new int[] {-20, -10, 5, 18, 22, 15, 5, -10, -22, -25};
    yCorners = new int[] {-10, -22, -20, -12, 5, 18, 23, 18, 8, -3};
    myColor = color(130, 130, 130);
    myCenterX = Math.random() * width;
    myCenterY = Math.random() * height;
    myXspeed = Math.random() * 2 - 1;
    myYspeed = Math.random() * 2 - 1;
    myPointDirection = Math.random() * 360;
    rotationSpeed = Math.random() * 2 - 1;
  }

  public Asteroid(boolean spawnAtEdge){
    this();
    if (spawnAtEdge){
      int edge = (int)(Math.random() * 4);
      if (edge == 0){
        myCenterX = Math.random() * width;
        myCenterY = 0;
        myYspeed = Math.random() * 1.5 + 0.3;
      } else if (edge == 1){
        myCenterX = Math.random() * width;
        myCenterY = height;
        myYspeed = -(Math.random() * 1.5 + 0.3);
      } else if (edge == 2){
        myCenterX = 0;
        myCenterY = Math.random() * height;
        myXspeed = Math.random() * 1.5 + 0.3;
      } else{
        myCenterX = width;
        myCenterY = Math.random() * height;
        myXspeed = -(Math.random() * 1.5 + 0.3);
      }
    }
  }

  public void move(){
    if (exploding){
      for (int i = 0; i < particleX.length; i++){
        particleX[i] += particleSpeedX[i];
        particleY[i] += particleSpeedY[i];
      }
      particleLife--;
    } else{
      super.move();
      turn(rotationSpeed);
    }
  }

  public void show(){
    if (exploding){
      stroke(130, 130, 130, particleLife * 3);
      for (int i = 0; i < particleX.length; i++){
        strokeWeight(3);
        point(particleX[i], particleY[i]);
      }
      strokeWeight(1);
    } else{
      fill(130, 130, 130);
      stroke(220, 220, 220);
      strokeWeight(2);
      translate((float)myCenterX, (float)myCenterY);
      float dRadians = (float)(myPointDirection * (Math.PI / 180));
      rotate(dRadians);
      beginShape();
      for (int i = 0; i < corners; i++){
        vertex(xCorners[i], yCorners[i]);
      }

      endShape(CLOSE);
      rotate(-dRadians);
      translate(-(float)myCenterX, -(float)myCenterY);
      strokeWeight(1);
    }
  }

  public void explode(){
    if (exploding){
      return;
    }

    exploding = true;
    particleX = new float[35];
    particleY = new float[35];
    particleSpeedX = new float[35];
    particleSpeedY = new float[35];
    particleLife = 80;

    for (int i = 0; i < particleX.length; i++){
      float angle = (float)(Math.random() * Math.PI * 2);
      float speed = (float)(Math.random() * 4 + 2);

      particleX[i] = (float)myCenterX;
      particleY[i] = (float)myCenterY;
      particleSpeedX[i] = (float)Math.cos(angle) * speed;
      particleSpeedY[i] = (float)Math.sin(angle) * speed;
    }
  }

  public boolean isFinished(){
    return exploding && particleLife <= 0;
  }

  public boolean isExploding(){
    return exploding;
  }

  public double getCenterX(){
    return myCenterX;
  }

  public double getCenterY(){
    return myCenterY;
  }
}
