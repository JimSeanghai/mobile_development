class Person {
  String _first;
  String _last;

  Person(this._first, this._last);

  void fullName() {
    print("My full name is ${_first + " " + _last}");
  }
}

void main() {
  Person p1 = Person("Jim", "Seanghai");
  p1.fullName();
}
