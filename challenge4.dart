class Point {
  final int _X; //using Final
  final int _Y;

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
  // p1._X = 2;  // so during the run time, we can not change the value
  // p1._Y = 4;
  p1.translate(10, 15);
}
