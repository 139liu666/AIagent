Object[] obj;
int nbObjects = 25;

void settings() {
  size(500, 500);
}

void setup() {
  obj = new Object[100];
  for (int i=0; i<nbObjects; i++) {
    obj[i] = new Object(new PVector(random(width), random(height)),
      new PVector(random(-5, 5), random(-5, 5)), 5);
  }
  frameRate(20);
}

void draw() {
  background(255);

  for (int i=0; i<nbObjects; i++) {
    obj[i].move();
    obj[i].display();
  }
}
