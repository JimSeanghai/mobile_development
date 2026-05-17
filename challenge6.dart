class Distance {
  final double meters;

  Distance.meters(this.meters);
  Distance.cms(double cms) : this.meters(cms * 100);
  Distance.kilo(double kilo) : this.meters(kilo / 1000);

  double get CMS => meters * 100;
  double get METER => meters;
  double get KILO => meters / 1000;

  Distance operator +(Distance other) {
    return Distance.meters(this.meters + other.meters);
  }
}

void main() {
  Distance d1 = Distance.kilo(2.1);
  Distance d2 = Distance.meters(2452);
  print((d1 + d2).KILO);
  
}
