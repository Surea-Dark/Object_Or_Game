class deathscreen {
    PVector pos;
    String text1;
    String text2;
    deathscreen() {
        pos = new PVector(0,0);
    }

    void display(int s) {
        // draws death screen
        fill(0);
        rect(pos.x,pos.y,width,height);
        if (s > 12000) {
            text1 = "You Win!!!";
            text2 = "Your score was: " + s + "\nGood job!\nPress R to restart!";
        } else {
            text1 = "You LOSE!!!";
            text2 = "Your score was: " + s + "\nIt has to be 12000 or heigher to win\nPress R to restart!";
        }
    }
}