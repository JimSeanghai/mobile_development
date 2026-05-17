class Point {
  int _X;
  int _Y;

  Point(this._X, this._Y);

  void translate(int dX, int dY) {
    int tranX = _X + dX;
    int tranY = _Y + dY;

    print("Number of translate X is: ${tranX}");
    print("Number of translate Y is: ${tranY}");
  }
}

void main() {
  Point p1 = Point(5, 10);
  p1.translate(10, 15);
}

