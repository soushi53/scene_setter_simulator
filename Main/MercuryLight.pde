public class MercuryLight extends Light {
    public MercuryLight(int x, int y, String objectName){
        super(x,y,objectName);
    }
    public void display(){
        strokeWeight(2);
        stroke(255);
        fill(255,255,0,brightness);
        ellipse(x,y,40,70);
        fill(255);
        text(brightness,x,y-50);
    }
}