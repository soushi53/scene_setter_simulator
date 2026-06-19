public abstract class LightColor extends Light{
    protected int r = 0;
    protected int g = 0;
    protected int b = 0;
    public LightColor(int x, int y, String objectName){
        super(x,y,objectName);
    }
    public void setR(int r){
        this.r = r;
    }
    public void setG(int g){
        this.g = g;
    }
    public void setB(int b){
        this.b = b;
    }
}