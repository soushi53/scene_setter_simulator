import java.util.*;
ArrayList<LED> leds;

void setup(){
    fullScreen();
    setupLight();
}
void draw(){
    background(0);
    summonLight();
}

void setupLight(){
    leds = new ArrayList<LED>();
    leds.add(new LED(width/2-150,height/3));
    leds.add(new LED(width/2-50,height/3));
    leds.add(new LED(width/2+50, height/3));
    leds.add(new LED(width/2+150, height/3));
}
void setupControl(){
    
}

void summonLight(){

}
void summonControl(){

}