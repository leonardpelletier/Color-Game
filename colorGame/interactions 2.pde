void mouseReleased() {

  if (mode == intro) {
    if (dist(width-100, 500, mouseX, mouseY) < 50) {
      mode = game;
    }
  } else if (mode == game) {
    if (mouseX < 300) {
      if (w==c) {
        correct += 1;
        background(green);
        success.rewind();
        success.play();
      } else {
        mode = gameover;
        background(red);
        music.pause();
        music.rewind();
        failure.rewind();
        failure.play();
      }
    } else {
      if (w!=c) {
        correct += 1;
        background(green);
        success.rewind();
        success.play();
      } else {
        mode = gameover;
        background(red);
        music.rewind();
        music.pause();
        failure.rewind();
        failure.play();
      }
    }
  } else if (mode == gameover) {

    if (dist(width-100, 500, mouseX, mouseY) < 50) {
      mode = intro;
      correct = 0;
      music.loop();
    }
  }

  //reset puzzle
  textsize = 0;
  float choice = random(1);
  if (choice < 0.5) {
    c = int(random(5));
    w = int(random(5));
  } else {
    c = int(random(5));
    w = c;
  }
}


void keyReleased() {
  if (keyCode == LEFT) {
    if (w==c) {
      win();
    } else {
      lose();
    }
  } else if (keyCode == RIGHT) {
    
    
  }
}

void lose() {
  mode = gameover;
  background(red);
  music.rewind();
  music.pause();
  failure.rewind();
  failure.play();
}
