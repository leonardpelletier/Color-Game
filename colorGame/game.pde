void game() {
  noStroke();

  //True/False Buttons
  fill(0);
  rect(0, 0, 300, 600); //false side
  fill(255);
  rect(300, 0, 300, 600); //true side
  fill(255);
  textSize(100);
  text("MATCH", 150, height/4);
  fill(0);
  textSize(100);
  text("DON'T\nMATCH", 450, height/4);

  //the puzzle
  angle = angle + 0.1;
  pushMatrix();
  translate(300, 350);
  rotate(angle);
  textSize(textsize);
  fill(colors[c]);
  text(colorWords[w], 0, 0);
  popMatrix();

  //increment timer and check for time limit
  textsize += 2;
  if (textsize == 200) {
    mode = gameover;
    music.pause();
    music.rewind();
    failure.rewind();
    failure.play();
  }
}
