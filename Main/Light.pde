public abstract class Light extends PlaceObject{
    protected int brightness = 0;
    public Light(int x, int y, String objectName){
        super(x,y,objectName);
    }
    public void enable(){
        brightness = 255;
    }
    public void disable(){
        brightness = 0;
    }
    public void setBrightness(int b){
        brightness = b;
    }
}