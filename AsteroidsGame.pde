Spaceship ship;
Star[] stars = new Star[100];

boolean thrusting = false;
int health = 3;

ArrayList<Asteroid> asteroids;
ArrayList<Bullet> bullets;

public void setup()
{
  size(800, 600);

  ship = new Spaceship();

  for(int i = 0; i < stars.length; i++)
  {
    stars[i] = new Star();
  }

  asteroids = new ArrayList<Asteroid>();

  for(int i = 0; i < 5; i++)
  {
    asteroids.add(new Asteroid());
  }
  bullets = new ArrayList<Bullet>();
}


  

  



public void draw()
{
  background(4, 3, 22);

  // stars
  for(int i = 0; i < stars.length; i++)
  {
    stars[i].show();
  }

  // health display
  fill(255);
  textSize(20);
  text("Health: " + health, 20, 30);

  // ship
  ship.thrusting = thrusting;
  ship.move();
  ship.show();

  // asteroids
for(int i = asteroids.size() - 1; i >= 0; i--)
{
    Asteroid a = asteroids.get(i);

    boolean asteroidDestroyed = false;

    for(int j = bullets.size() - 1; j >= 0; j--)
    {
        Bullet b = bullets.get(j);

        float bulletDistance = dist(
            (float)b.getX(),
            (float)b.getY(),
            (float)a.getX(),
            (float)a.getY()
        );

        if(bulletDistance < 20)
        {
            asteroids.remove(i);
            bullets.remove(j);

            asteroidDestroyed = true;
            break;
        }
    }

    if(!asteroidDestroyed)
    {
        float shipDistance = dist(
            (float)ship.getX(),
            (float)ship.getY(),
            (float)a.getX(),
            (float)a.getY()
        );

        if(shipDistance < 20)
        {
            asteroids.remove(i);
            health--;
        }
        else
        {
            a.move();
            a.show();
        }
    }
}


    
  

  // bullets
  for(int j = bullets.size() - 1; j >= 0; j--)
  {
    Bullet b = bullets.get(j);

    b.move();
    b.show();
  }
}

public void keyPressed()
{
  if(key == 'a' || key == 'A')
  {
    ship.turn(-10);
  }

  if(key == 'd' || key == 'D')
  {
    ship.turn(10);
  }

  if(key == 'w' || key == 'W')
  {
    thrusting = true;
    ship.accelerate(0.05);
  }

  if(key == 's' || key == 'S')
  {
    ship.accelerate(-0.02);
  }

  if(key == 'h' || key == 'H')
  {
    ship.hyperspace();
  }

  if(key == ' ')
  {
    ship.stopShip();
  }
  
  if(key == 'f' || key == 'F')
  {
    bullets.add(new Bullet(ship, -25));
    bullets.add(new Bullet(ship, 25));
  }
}

public void keyReleased()
{
  if(key == 'w' || key == 'W')
  {
    thrusting = false;
  }
}
