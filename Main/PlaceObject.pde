public abstract class PlaceObject{
    protected int x = 0;
    protected int y = 0;
    protected String objectName;
    public PlaceObject(int x, int y, String objectName){
        this.x = x;
        this.y = y;
        this.objectName = objectName;
    }
    public abstract void display();
    public String getName(){
        return objectName;
    }
}