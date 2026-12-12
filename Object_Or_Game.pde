PVector textpos1 = new PVector(-10,-10);
PVector textpos2 = new PVector(-10,-10);
int textsize1 = 5;
int textsize2 = 10;
String text1 = "Gay";
String text2 = "Lesbian";
boolean gameon = false;

void setup() {
    size(400,400);
}

void draw() {
    background(255);
    rectMode(CORNERS);
    if (gameon == true) {
        fill(200);
        noStroke();
        rect(0,250,400,300);
        stroke(253,0,0);
        strokeWeight(2);
        line(0,275,400,275);
    }
    
    // text 1
    textSize(textsize1);
    text(text1,textpos1.x,textpos1.y);
    // text 2
    textSize(textsize1);
    text(text2,textpos2.x,textpos2.y);
}