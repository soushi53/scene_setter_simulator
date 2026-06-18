import java.util.*;
public class ControlLevel extends Controller{
    public ControlLevel(int x, int y, int w, int h, ArrayList<Light> targets){
        super(x,y, w, h,targets);
    }
    public void move(){
        int startx = 0;
        int starty = 0;
        if(x-w/2<mouseX<x+w/2&&y-h/2<mouseY<y+h/2&&mousePressed){
            if(!dragging){
                dragging = true;
                startx = mouseX;
                starty = mouseY;
            }
        } else {
            dragging = false;
        }

        if(dragging){

        }
    }
}