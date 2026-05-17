class Point {
  int x;
  int y;

  Point(this.x, this.y);

  String toString() {
    return "X = $x , Y = $y";
  }
}

class Rect {
  Point topLeft;
  Point bottomRight;

  Rect(this.topLeft, this.bottomRight);

  int get width => bottomRight.x - topLeft.x;
  int get height => topLeft.y - bottomRight.y;

  int get area => width * height;

  String toString() {
    return "area = $area , Width = $width, Height = $height";
  }
}

void main() {
  Point p1 = Point(2, 4);
  Point p2 = Point(4, 2);

  var r1 = Rect(p1, p2);

  print(p1);
  print(p2);
  print(r1);
}
