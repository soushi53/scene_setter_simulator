public abstract class Light extends PlaceObject{
    protected int brightness = 0;
    protected int interval = 0;
    protected boolean isPush = false;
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
    public void setPulseInterval(int interval){
        this.interval = interval;
    }
    public void doPulse(){
        if(interval!=0){
            if(TimeKeeper.getTime()%(512/interval+1)!=0){
                brightness = 0;
            }
        }
    }
    public void setPush(boolean isPush){
        this.isPush = isPush;
    }
    public boolean getPush(){
        return isPush;
    }
}