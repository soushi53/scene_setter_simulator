public class Kill extends ControlButton {
  protected boolean mode = false;
  private boolean flag = false;
  public Kill(int x, int y, int w, int h, String objectName, ArrayList<Light> targets) {
    super(x, y, w, h, objectName, targets);
  }
  public boolean getMode() {
    return mode;
  }

  public void display() {
    super.display();
    if (mode) {
      text("true", x, y+50);
    } else {
      text("false", x, y+50);
    }
  }
  public void execKill() {
    if (mousePressed&&isWithin()) {
      if (!flag) {
        flag = true;
        if (mode) {
          mode = false;
        } else {
          mode = true;
        }
      }
    } else {
      flag = false;
    }
    if (mode) {
      boolean haspush = false;
      for (PlaceObject object : objects) {
        if (object instanceof ControlArea) {
          if (((ControlArea)object).cb.pushing) {
            haspush = true;
          }
        }
      }
      if (haspush) {
        for (PlaceObject object : objects) {
          if (object instanceof ControlArea) {
            if (!((ControlArea)object).cb.pushing) {
              ((ControlArea)object).cb.setZeroLevel();
              ((ControlArea)object).cl.setZeroLevel();
            }
          }
        }
      }
    }
  }
}
