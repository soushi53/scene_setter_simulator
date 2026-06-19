import java.util.*;
public abstract class Controller extends PlaceObject {
    protected ArrayList<? extends Light> targets;
    protected int w = 0;
    protected int h = 0;
    protected int level = 0;
    public abstract void exec();
    public Controller(int x, int y,int w, int h, String objectName, ArrayList<? extends Light> targets){
        super(x,y,objectName);
        this.targets = targets;
        this.w = w;
        this.h = h;
    }

    public void display(){
        strokeWeight(2);
        stroke(0);
        fill(150,150,150);
        if(isWithin()){
            fill(200,200,200);
        }
        rect(x-w/2,y-h/2, w,h);
    }
    public boolean isWithin(){
        if(x-w/2<mouseX&&mouseX<x+w/2&&y-h<mouseY&&mouseY<y+h){
            return true;
        } else {
            return false;
        }
    }
    public int getLevel(){
        return level;
    }
    public void setZeroLevel(){
        level = 0;
    }


}