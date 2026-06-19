import java.util.*;
public class ControlArea extends PlaceObject{
    ArrayList<? extends Light> targets;
    ControlLevel cl;
    ControlButton cb;
    public ControlArea(int x, int y, String objectName, ArrayList<? extends Light> targets){
        super(x,y,objectName);
        this.targets = targets;
        cl = new ControlLevel(x,y,40,60,150,objectName, targets);
        cb = new ControlButton(x,y+70,40,30,objectName,targets);
    }
public void adjustTarget(){

    }
    public void adjustTarget(int level){
        for (Light t : targets){
            t.setBrightness(level);
        }
    }
    public void adjustTarget(String type, int level){
        for (Light t : targets){
            if(t instanceof LightColor){
                switch(type){
                    case "R":
                        ((LightColor)t).setR(level);
                        break;
                    case "G":
                        ((LightColor)t).setG(level);
                        break;
                    case "B":
                        ((LightColor)t).setB(level);
                        break;
                    }
            }
            if(type=="P"){
                t.setPulseInterval(level);
            }

        }
    }

    public void display(){
        cl.display();
        cb.display();
    }
    public void exec(){
        cl.exec();
        cb.exec();
        int level = max(cl.getLevel(),cb.getLevel());
        switch(objectName){
            case "LED_R":
                adjustTarget("R",level);
                break;
            case "LED_G":
                adjustTarget("G",level);
                break;
            case "LED_B":
                adjustTarget("B",level);
                break;
            case "LED_P":
                adjustTarget("P",level);
            default:
                adjustTarget(level);
                break;
        }
        fill(255,255,255);
        text(level,x,y+50);
    }

}