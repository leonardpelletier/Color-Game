void gameOver() {
  
  if (correct > mostCorrectEver) {
    mostCorrectEver = correct;
  }
  
  background(255, 0, 0);
  
  textFont(helvetica);
  textSize(70);
  strokeWeight(5);
  if (dist(width-100, 500, mouseX, mouseY) < 50) {
    stroke(255);
    fill(0);
    circle(width-100, 500, 100);
    fill(255);
    text("→", width-100, 500);
  } else {
    stroke(0); 
    fill(255);
    circle(width-100, 500, 100);
    fill(0);
    text("→", width-100, 500); 
  }
  
  textFont(myFont);
  textSize(sin(a)*25+100);
  fill(0);
  text("GAME OVER", 305, 145);
  fill(255);
  text("GAME OVER", 300, 150);
  a = a + 0.05;
  
  float b = a + PI;
  textSize(sin(b)*25+100);
  fill(0);
  text("Score: " + correct, 305, 295);
  fill(255);
  text("Score: " + correct, 300, 300);
  
  fill(0);
  text("Best: " + mostCorrectEver, 305, 395);
  fill(255);
  text("Best: " + mostCorrectEver, 300, 400);
  
}
