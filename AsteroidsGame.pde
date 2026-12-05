Star[] stars;
Spaceship bob;
ArrayList<Asteroid> asteroids;
ArrayList<Bullet> shots;

boolean leftPressed = false;
boolean rightPressed = false;
boolean upPressed = false;
boolean downPressed = false;

int score = 0;

public void setup(){
  size(600, 600);
  bob = new Spaceship();
  stars = new Star[300];
  for (int i = 0; i < stars.length; i++){
    stars[i] = new Star();
  }

  asteroids = new ArrayList<Asteroid>();
  shots = new ArrayList<Bullet>();

  for (int i = 0; i < 12; i++){
    asteroids.add(new Asteroid());
  }
}

public void draw(){
  background(0);

  if (leftPressed){
    bob.turn(-4);
  }

  if (rightPressed){
    bob.turn(4);
  }

  if (upPressed){
    bob.accelerate(0.1);
  }

  if (downPressed){
    bob.accelerate(-0.1);
  }

  bob.setAccelerating(upPressed || downPressed);

  for (int i = 0; i < stars.length; i++){
    stars[i].move();
    stars[i].show();
  }

  bob.move();
  bob.show();

  for (int i = shots.size() - 1; i >= 0; i--){
    Bullet b = shots.get(i);

    b.move();
    b.show();

    if (b.getCenterX() < 0 || b.getCenterX() > width || b.getCenterY() < 0 || b.getCenterY() > height){
      shots.remove(i);
    }
  }

  for (int i = shots.size() - 1; i >= 0; i--){
    Bullet b = shots.get(i);
    for (int j = asteroids.size() - 1; j >= 0; j--){
      Asteroid a = asteroids.get(j);
      double distance = dist((float)b.getCenterX(), (float)b.getCenterY(), (float)a.getCenterX(),(float)a.getCenterY());

      if (distance < 25){
        shots.remove(i);
        asteroids.remove(j);
        score++;
        break;
      }
    }
  }

  for (int i = asteroids.size() - 1; i >= 0; i--){
    Asteroid a = asteroids.get(i);
    if (a.isExploding()){
      a.move();
      a.show();

      if (a.isFinished()){
        asteroids.remove(i);
      }
    } else{
      double distance = dist((float)bob.getCenterX(), (float)bob.getCenterY(), (float)a.getCenterX(), (float)a.getCenterY());

      if (distance < 35){
        a.explode();
      } else{
        a.move();
        a.show();
      }
    }
  }

  int attempts = 0;
  while (asteroids.size() < 12 && attempts < 30){
    Asteroid newAsteroid = new Asteroid(true);
    double spawnDist = dist((float)bob.getCenterX(), (float)bob.getCenterY(), (float)newAsteroid.getCenterX(), (float)newAsteroid.getCenterY());

    if (spawnDist > 100){
      asteroids.add(newAsteroid);
    }
    attempts++;
  }

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(20);
  text("ASTEROIDS SHOT DOWN:", width / 2, 25);
  textAlign(LEFT, CENTER);
  text(score, width / 2 + 112, 25);
}

public void keyPressed(){
  if (key == 'a' || key == 'A'){
    leftPressed = true;
  } else if (key == 'd' || key == 'D'){
    rightPressed = true;
  } else if (key == 'w' || key == 'W'){
    upPressed = true;
  } else if (key == 's' || key == 'S'){
    downPressed = true;
  } else if (key == 'h' || key == 'H'){
    bob.hyperspace();
  } else if (key == 'p' || key == 'P'){
    shots.add(new Bullet(bob));
  }
}

public void keyReleased(){
  if (key == 'a' || key == 'A'){
    leftPressed = false;
  } else if (key == 'd' || key == 'D'){
    rightPressed = false;
  } else if (key == 'w' || key == 'W'){
    upPressed = false;
  } else if (key == 's' || key == 'S'){
    downPressed = false;
  }
}

