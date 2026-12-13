import processing.sound.*;
SoundFile song;
ArrayList<tile> tiles= new ArrayList<tile>();
PImage tileleft;
PImage tileright;
PImage tileup;
PImage tiledown;
PVector textpos1 = new PVector(-10,-10);
PVector textpos2 = new PVector(-10,-10);
int textsize1 = 0;
int textsize2 = 0;
String text1 = "test1";
String text2 = "test2";
boolean gameon = false;
int timer = 0;
int score = 0;

void setup() {
    size(400,400);
    song = new SoundFile(this, "Voidic_Rush.mp3");
    tiledown = loadImage("tile_up.png"); // I named my files wrong :3
    tileright = loadImage("tile_right.png");
    tileleft = loadImage("tile_left.png");
    tileup = loadImage("tile_down.png");
    tiles.add(new tile(1,2,tileleft,tileup,tiledown,tileright));
}

void draw() {
    rectMode(CORNERS);
    if (gameon == true) {
        background(0);
        text1 = "";
        text2 = "";
        noStroke();
        fill(94, 51, 143);
        rect(0,200,400,400);
        fill(200);
        rect(0,300,400,250);
        stroke(253,0,0);
        strokeWeight(2);
        line(0,275,400,275); 
        line((width/6),0,(width/6),400);
        line((width/6)*2,0,(width/6)*2,400);
        line((width/6)*4,0,(width/6)*4,400);
        line((width/6)*5,0,(width/6)*5,400);
        for (int item = 0; item < tiles.size(); item++) {
            tiles.get(item).move(timer);
            tiles.get(item).display();
            if (tiles.get(item).dead) {tiles.remove(item);}
        }
        timer++;
        println(score);
    } else {
        background(255);
        fill(200,20,20);
        textsize1 = 50;
        textsize2 = 20;
        textpos1.set(200,100);
        textpos2.set(200,257);
        text1 = "Music Mayhem";
        text2 = "Play?\n\nUse Arrow keys to hit the notes\nHit the notes on the red line to score\nthe most points";
        rect(150,250,250,280);
    }
    
    // text 1
    fill(0);
    textAlign(CENTER,CENTER);
    textSize(textsize1);
    text(text1,textpos1.x,textpos1.y);
    // text 2
    textAlign(CENTER,TOP);
    textSize(textsize2);
    text(text2,textpos2.x,textpos2.y);
}

void mousePressed()  {
    if (gameon == false && mouseX < 250 && mouseX > 150 && mouseY > 250 && mouseY < 280) {
        gameon = true;
    }
}

void keyPressed() {
    for (int item = 0; item < tiles.size(); item++) {
        score += tiles.get(item).hit();
    }
}