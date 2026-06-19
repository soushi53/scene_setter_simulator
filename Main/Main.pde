import java.util.*;
ArrayList<PlaceObject> objects = new ArrayList<PlaceObject>();
ArrayList<Light> lights = new ArrayList<Light>();
ArrayList<LED> leds = new ArrayList<LED>();
ArrayList<MercuryLight> hgs = new ArrayList<MercuryLight>();
ArrayList<EyeLight> eyes = new ArrayList<EyeLight>();

Kill killer;
void setup(){
    fullScreen();
    frameRate(Const.FPS);
    setupObject();
}
void draw(){
    background(0);
    TimeKeeper.tick();
    displayObject();
    killer.execKill();
}

void setupObject(){
    leds.add(new LED(width/2-150,height/12, "LED1"));
    leds.add(new LED(width/2-50,height/12, "LED2"));
    leds.add(new LED(width/2+50, height/12, "LED3"));
    leds.add(new LED(width/2+150, height/12, "LED4"));
    objects.add(leds.get(0));
    objects.add(leds.get(1));
    objects.add(leds.get(2));
    objects.add(leds.get(3));

    hgs.add(new MercuryLight(width/2-400, height/12, "Hg_1"));
    hgs.add(new MercuryLight(width/2+400, height/12, "Hg_2"));
    hgs.add(new MercuryLight(width/2-400, height/4, "Hg_3"));
    hgs.add(new MercuryLight(width/2+400, height/4, "Hg_4"));
    objects.add(hgs.get(0));
    objects.add(hgs.get(1));
    objects.add(hgs.get(2));
    objects.add(hgs.get(3));
    objects.add(new ControlArea(300,height/2,"Hg_1",new ArrayList<MercuryLight>(List.of(hgs.get(0)))));
    objects.add(new ControlArea(375,height/2,"Hg_2",new ArrayList<MercuryLight>(List.of(hgs.get(1)))));
    objects.add(new ControlArea(450,height/2,"Hg_3",new ArrayList<MercuryLight>(List.of(hgs.get(2)))));
    objects.add(new ControlArea(525,height/2,"Hg_4",new ArrayList<MercuryLight>(List.of(hgs.get(3)))));
    eyes.add(new EyeLight(width/2-50, height/5, "EYE_1"));
    eyes.add(new EyeLight(width/2+50, height/5, "EYE_2"));
    objects.add(eyes.get(0));
    objects.add(eyes.get(1));
    objects.add(new ControlArea(600,height/2,"EYE_1",new ArrayList<EyeLight>(List.of(eyes.get(0)))));
    objects.add(new ControlArea(675,height/2,"EYE_2",new ArrayList<EyeLight>(List.of(eyes.get(1)))));
    
    //objects.add(new ControlArea(300,height*5/6,"CA7",null));
    //objects.add(new ControlArea(375,height*5/6,"CA8",null));
    //objects.add(new ControlArea(450,height*5/6,"CA9",null));
    //objects.add(new ControlArea(525,height*5/6,"CA10",null));
    //objects.add(new ControlArea(600,height*5/6,"CA11",null));
    objects.add(new ControlArea(675,height*5/6,"LED_R",leds));
    objects.add(new ControlArea(750,height*5/6,"LED_G",leds));
    objects.add(new ControlArea(825,height*5/6,"LED_B",leds));
    //objects.add(new ControlArea(900,height*5/6,"CA15",null));
    objects.add(new ControlArea(975,height*5/6,"LED_P",leds));
    //objects.add(new ControlArea(1050,height*5/6,"CA17",null));
    objects.add(new ControlArea(1125,height*5/6,"LED_E",leds));

    for(LED led : leds){
        lights.add(led);
    }
    for(MercuryLight hg : hgs){
        lights.add(hg);
    }
    for(EyeLight eye : eyes){
        lights.add(eye);
    }
    killer = new Kill(1400,height/2,40,30,"KILL",lights);
    objects.add(killer);
}


void displayObject(){
    for(PlaceObject object : objects){
        object.display();
        if(object instanceof ControlArea){
            ((ControlArea)object).exec();
        }
    }


}