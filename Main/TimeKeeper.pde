public static class TimeKeeper{
    public static int spent;
    public static void reset(){
        spent = 0;
    }
    public static int getTime(){
        return spent;
    }
    public static void tick(){
        spent++;
    }
}