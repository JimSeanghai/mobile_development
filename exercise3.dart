class CustomDuration {
  final int miliSec;

  CustomDuration.milisecond(this.miliSec);
  CustomDuration.hour(int hour) : miliSec = hour * 60 * 60 * 1000;
  CustomDuration.minute(int minute) : miliSec = minute * 60 * 1000;
  CustomDuration.second(int second) : miliSec = second * 1000;

  int get ms => miliSec;
  double get sec => miliSec / 1000;
  double get min => miliSec / (60 * 1000);
  double get hr => miliSec / (60 * 60 * 1000);

  bool operator >(CustomDuration other) {
    return miliSec > other.miliSec;
  }
  CustomDuration operator +(CustomDuration other) {
    return CustomDuration.milisecond(miliSec + other.miliSec);
  }
  CustomDuration operator -(CustomDuration other) {
    int result = miliSec - other.miliSec;
    if (result < 0) {
      result = 0;
    }
    return CustomDuration.milisecond(result);
  }
}

void main() {
  var d1 = CustomDuration.minute(2);
  var d2 = CustomDuration.second(30);

  print(d1 > d2);
  var d3 = d1 + d2;
  print(d3.ms);
  var d4 = d2 - d1;
  print(d4.ms);
}
