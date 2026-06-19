public class LED extends LightColor {
    public LED(int x, int y, String objectName){
        super(x,y,objectName);
    }
    public void display(){
        doPulse();
        stroke(255);
        strokeWeight(3);
        fill(r,g,b,brightness);
        circle(x,y,60);
        fill(255,255,255);
        text(r+","+g+","+b+","+brightness,x,y-50);
    }
}