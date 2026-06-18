import java.util.*;
public abstract class Controller extends PlaceObject {
    protected ArrayList<Light> targets;
    protected boolean dragging = false;
    protected int w = 0;
    protected int h = 0;
    public Controller(int x, int y,int w, int h, ArrayList<Light> targets){
        super(x,y);
        this.targets = targets;
        this.w = w;
        this.h = h;
    }
    public void display(){
        strokeWeight(2);
        stroke(0);
        fill(50,50,50);
        rect(x-w/2, y+h/2);
    }


}