public class Kill extends ControlButton{
    protected boolean mode = false;
    public Kill(int x, int y, int w, int h, String objectName, ArrayList<Light> targets){
        super(x,y,w,h,objectName,targets);
    }
    public boolean getMode(){
        return mode;
    }
    public void setMode(boolean mode){
        this.mode = mode;
    }
}