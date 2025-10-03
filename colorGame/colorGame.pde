//Len Pelletier
//Sept 16, 2021
//The Color Game, a review project for Programming 12

import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;


//Color pallete
color red    = #DF151A;
color orange = #FD8603;
color yellow = #F4F328;
color green  = #00DA3C;
color blue   = #00CBE7;
color black  = #000000;
color white  = #FFFFFF;

//Arrays
color[]  colors = {red, orange, yellow, green, blue};
String[] colorWords = {"red", "orange", "yellow", "green", "blue"};
PImage[] gif = new PImage[30];

//other variables
float angle = 0;
float a = 0;
float textsize = 0;

int n = 0;
int c = 0;
int w = 0;
int correct = 0;
int mostCorrectEver = 0;
String leadingZero = "0";
PFont myFont, helvetica; 

//mode framework
final int intro    = 0;
final int game     = 1;
final int gameover = 2;
int mode = intro;

//music
Minim minim;
AudioPlayer music, success, failure;

void setup() {
  size(600, 600);
  myFont = createFont("font/Runaround Kid DEMO.otf", 200);
  textAlign(CENTER, CENTER);
  textSize(200);
  textFont(myFont);

  c = int(random(5));
  w = int(random(5));
  for (int i = 0; i < gif.length; i++) {
    if (i+2 < 10) leadingZero = "0"; 
    else leadingZero = "";
    gif[i] = loadImage("img/frame_"+leadingZero+(i+2)+"_delay-0.03s.png");
  }
  
  String[] fonts = PFont.list();
  for (int i = 0; i < fonts.length; i++) {
    println(fonts[i]);
  }
  
  helvetica = createFont("Helvetica", 100);
  
  //Minim 
  minim = new Minim(this);
  music   = minim.loadFile("MUSIC.mp3");
  success = minim.loadFile("SUCCESS.wav");
  failure = minim.loadFile("FAILURE.wav");
  
  music.loop();
}

void draw() {
  if (mode == intro) { 
    intro();
  } else if (mode == game) {
    game();
  } else if (mode == gameover) {
    gameOver();
  } else {
    println("Mode error");
  }
}
