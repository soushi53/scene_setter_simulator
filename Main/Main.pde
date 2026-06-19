import java.util.*;
ArrayList<PlaceObject> objects = new ArrayList<PlaceObject>();
ArrayList<LED> leds = new ArrayList<LED>();

void setup(){
    fullScreen();
    frameRate(Const.FPS);
    setupObject();
}
void draw(){
    background(0);
    displayObject();
}

void setupObject(){
    leds.add(new LED(width/2-150,height/6, "LED1"));
    leds.add(new LED(width/2-50,height/6, "LED2"));
    leds.add(new LED(width/2+50, height/6, "LED3"));
    leds.add(new LED(width/2+150, height/6, "LED4"));
    objects.add(leds.get(0));
    objects.add(leds.get(1));
    objects.add(leds.get(2));
    objects.add(leds.get(3));

    objects.add(new ControlArea(100,height/2,"CA1",null));
    objects.add(new ControlArea(200,height/2,"CA2",null));
    objects.add(new ControlArea(300,height/2,"CA3",null));
    objects.add(new ControlArea(400,height/2,"CA4",null));
    objects.add(new ControlArea(500,height/2,"CA5",null));
    objects.add(new ControlArea(600,height/2,"CA6",null));
    
    objects.add(new ControlArea(100,height*5/6,"CA7",null));
    objects.add(new ControlArea(200,height*5/6,"CA8",null));
    objects.add(new ControlArea(300,height*5/6,"CA9",null));
    objects.add(new ControlArea(400,height*5/6,"CA10",null));
    objects.add(new ControlArea(500,height*5/6,"CA11",null));
    objects.add(new ControlArea(600,height*5/6,"LED_R",leds));
    objects.add(new ControlArea(700,height*5/6,"LED_G",leds));
    objects.add(new ControlArea(800,height*5/6,"LED_B",leds));
    objects.add(new ControlArea(900,height*5/6,"LED_E",leds));
    objects.add(new ControlArea(1000,height*5/6,"CA16",null));
    objects.add(new ControlArea(1100,height*5/6,"CA17",null));
    objects.add(new ControlArea(1200,height*5/6,"CA18",null));

}


void displayObject(){
    for(PlaceObject object : objects){
        object.display();
        if(object instanceof ControlArea){
            ((ControlArea)object).exec();
        }
    }
}