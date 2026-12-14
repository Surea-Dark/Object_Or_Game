class tile {
    PVector acc;
    PVector vel;
    PVector pos;
    int entertime;
    boolean dead;
    PImage note;
    int linenum;
    // initializing all of the variables
    tile(int time, int line, PImage line1, PImage line2, PImage line3, PImage line4) {
        if (line == 1) {
            pos = new PVector((width/6),-30);
            note = line1;
        } else if (line == 2) {
            pos = new PVector((width/6)*2,-30);
            note = line2;
        } else if (line == 3) {
            pos = new PVector((width/6)*4,-30);
            note = line3;
        } else if (line == 4) {
            pos = new PVector((width/6)*5,-30);
            note = line4;
        }
        linenum = line;
        entertime = time;
        vel= new PVector(0,0);
        acc = new PVector(0,0.1);
    }
    // moven the blocks when the time is right
    void move(int timer) {
        if (timer > entertime){
            vel.y = constrain(vel.y + acc.y,0,7);
            pos.add(vel);
            if (pos.y > height + 50) {
                dead = true;
            }
        }
    }
    // displaying the shtuff
    void display() {
        imageMode(CENTER);
        image(note,pos.x,pos.y,32*2,32*2);
    }

    int hit() {
        if (linenum == 1 && keyCode == LEFT && dist((width/6),275,pos.x,pos.y) < 50) {
            dead = true;
            return int(50 - dist((width/6),275,pos.x,pos.y));
        } else if (linenum == 2 && keyCode == UP && dist((width/6)*2,275,pos.x,pos.y) < 50) {
            dead = true;
            return int(50 - dist((width/6)*2,275,pos.x,pos.y));
        } else if (linenum == 3 && keyCode == DOWN && dist((width/6)*4,275,pos.x,pos.y) < 50) {
            dead = true;
            return int(50 - dist((width/6)*4,275,pos.x,pos.y));
        } else if (linenum == 4 && keyCode == RIGHT && dist((width/6)*5,275,pos.x,pos.y) < 50) {
            dead = true;
            return int(50 - dist((width/6)*5,275,pos.x,pos.y));
        } else {
            return 0;
        }
    }
}
