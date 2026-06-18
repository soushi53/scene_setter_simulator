public class LED extends LightColor {
    public LED(int x, int y){
        super(x,y);
    }
    public void display(){
        stroke(0,0,0);
        strokeWeight(5);
        fill(r,g,b);
        circle(x,y,25);
    }
}