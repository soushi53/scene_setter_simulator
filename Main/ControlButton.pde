import java.util.*;
public class ControlButton extends Controller {
    public boolean pushing = false;
    public ControlButton(int x, int y, int w, int h, String objectName, ArrayList<? extends Light> targets){
        super(x,y,w,h,objectName,targets);
    }
    public void exec(){
        if(isWithin()&&mousePressed){
            level = 255;
            pushing = true;
        } else {
            level = 0;
            pushing = false;
        }
    }
    
}