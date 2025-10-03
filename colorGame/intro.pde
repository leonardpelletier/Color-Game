void intro() {
  image(gif[n], 0, 0, width, height);
  n++;
  if (n >= gif.length) n = 0;
  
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
  
  fill(0);
  
  
  strokeWeight(1);
  
  textFont(myFont);
  fill(0);
  textSize(sin(a)*50+100);
  text("COLOR\n THEORY", 305, 245);
  fill(colors[c]);
  text("COLOR\n THEORY", 300, 250);
  a = a + 0.05;
  
  
}
