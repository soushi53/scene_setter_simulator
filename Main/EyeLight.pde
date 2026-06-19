public class EyeLight extends Light {
    public EyeLight(int x, int y, String objectName){
        super(x,y,objectName);
    }
    public void display(){
        strokeWeight(2);
        stroke(255);
        fill(255,255,0,brightness);
        rect(x-30,y-30,35,35);
        fill(255);
        text(brightness,x,y-50);
    }
}