public abstract class PlaceObject{
    protected int x = 0;
    protected int y = 0;
    public PlaceObject(int x, int y){
        this.x = x;
        this.y = y;
    }
    public abstract void display();
}