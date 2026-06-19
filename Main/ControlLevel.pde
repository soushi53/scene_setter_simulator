import java.util.*;
public class ControlLevel extends Controller{
    protected int length;
    protected int defaulty;
    public ControlLevel(int x, int y, int w, int h, int length, String objectName, ArrayList<? extends Light> targets){
        super(x,y, w, h,objectName,targets);
        this.length = length;
        defaulty = y;
    }
    public void exec(){
        if(isWithin()&&mousePressed){
            y = mouseY;
        }
        if(defaulty < y){
            y = defaulty;
        }
        if(defaulty - length > y){
            y = defaulty - length;
        }
        level = (int)(((defaulty-y)*255/length));
    }
}