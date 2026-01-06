class Object {
  PVector pos;
  PVector speed;
  PVector accel;
  float radius;
  float diameter;
  float maxSpeed = 3;
  float maxForce = 0.05;

  Object(PVector p, PVector s, int r) {
    pos = p;
    speed = s;
    accel = new PVector();
    radius = r;
    diameter = r * 2;
  }

  void move() {
    PVector sep = separate(obj);
    PVector ali = align(obj);
    PVector coh = cohesion(obj);
    
    sep.mult(1.8);
    ali.mult(1.0);
    coh.mult(1.0);

    accel.add(sep);
    accel.add(ali);
    accel.add(coh);
    
    float d = dist(mouseX, mouseY, pos.x, pos.y);

    accel.x = (mouseX - pos.x) * 20 / (d * d);
    accel.y = (mouseY - pos.y) * 20 / (d * d);

    speed.x += accel.x;
    speed.y += accel.y;
    speed.limit(maxSpeed);

    pos.x += speed.x;
    pos.y += speed.y;

    bounce();
    
    accel.mult(0);
  }

  void bounce() {
    if (pos.x > width - radius) {
      speed.x *= -1;
      pos.x = width - radius;
    }
    if (pos.x < radius) {
      speed.x *= -1;
      pos.x = radius;
    }
    if (pos.y > height - radius) {
      speed.y *= -0.9;
      speed.x *= 0.98;
      pos.y = height - radius;
    }
    if (pos.y < radius) {
      speed.y *= -1;
      pos.y = radius;
    }
  }
  
  PVector separate(Object[] others){
    float desired = 25;
    PVector steer = new PVector();
    int count = 0;

    for (Object o : others) {
      if (o == null) continue;

      float d = PVector.dist(pos, o.pos);
      if (d > 0 && d < desired) {
        PVector diff = PVector.sub(pos, o.pos);
        diff.normalize();
        diff.div(d);
        steer.add(diff);
        count++;
      }
    }

    if (count > 0) steer.div(count);

    if (steer.mag() > 0) {
      steer.setMag(maxSpeed);
      steer.sub(speed);
      steer.limit(maxForce);
    }
    return steer;
  }
  
  PVector align(Object[] others) {
    float neighborDist = 50;
    PVector sum = new PVector();
    int count = 0;

    for (Object o : others) {
      if (o == null) continue;

      float d = PVector.dist(pos, o.pos);
      if (d > 0 && d < neighborDist) {
        sum.add(o.speed);
        count++;
      }
    }

    if (count > 0) {
      sum.div(count);
      sum.setMag(maxSpeed);
      PVector steer = PVector.sub(sum, speed);
      steer.limit(maxForce);
      return steer;
    }
    return new PVector();
  }
  
  PVector cohesion(Object[] others) {
    float neighborDist = 50;
    PVector sum = new PVector();
    int count = 0;

    for (Object o : others) {
      if (o == null) continue;

      float d = PVector.dist(pos, o.pos);
      if (d > 0 && d < neighborDist) {
        sum.add(o.pos);
        count++;
      }
    }

    if (count > 0) {
      sum.div(count);
      PVector desired = PVector.sub(sum, pos);
      desired.setMag(maxSpeed);
      PVector steer = PVector.sub(desired, speed);
      steer.limit(maxForce);
      return steer;
    }
    return new PVector();
  }
  
  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    circle(0, 0, diameter);
    line(0, 0, speed.x*5, speed.y*5);
    popMatrix();
  }
}
