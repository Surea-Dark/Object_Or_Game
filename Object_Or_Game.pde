import processing.sound.*;
SoundFile song;
ArrayList<tile> tiles= new ArrayList<tile>();

PVector textpos1 = new PVector(-10,-10);
PVector textpos2 = new PVector(-10,-10);
int textsize1 = 0;
int textsize2 = 0;
String text1 = "Gay";
String text2 = "Lesbian";
boolean gameon = false;

void setup() {
    size(400,400);
    song = new SoundFile(this, "Voidic_Rush.mp3");
}

void draw() {
    background(255);
    rectMode(CORNERS);
    if (gameon == true) {
        if (!song.isPlaying()) {song.play();}
        text1 = "";
        text2 = "";
        fill(200);
        noStroke();
        rect(0,300,400,250);
        stroke(253,0,0);
        strokeWeight(2);
        line(0,275,400,275);








    } else {
        fill(200,20,20);
        textsize1 = 50;
        textsize2 = 20;
        textpos1.set(200,100);
        textpos2.set(200,257);
        text1 = "Music Mayhem";
        text2 = "Play?\n\nUse WASD or Arrow keys to hit the notes\nHit the notes on the red line to score\nthe most points";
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
