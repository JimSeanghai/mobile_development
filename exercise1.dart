class Empleyee {
  String _name;
  final double _baseSalary;

  List<String> _skills = [];
  List<Address> _addresses = [];
  double _yearOfExperience;
   
  String get name => _name;
  double get baseSalary => _baseSalary;
  double get yearOfExperience => _yearOfExperience;
  List<String> get skills => _skills;
  List<Address> get addresses => _addresses;
  
  Empleyee({
    required String name,
    required double baseSalary,
    required double yearOfExperience,
  }) : _name = name,
       _baseSalary = baseSalary,
       _yearOfExperience = yearOfExperience;

  double computeSalary(String? skillName) {
    double salary = _baseSalary;
    salary += _yearOfExperience * 2000;

    if (skillName == _skills[0]) {
      salary += 5000;
    } else if (skillName == _skills[1]) {
      salary += 3000;
    } else if (skillName == _skills[2]) {
      salary += 1000;
    } else {
      salary += 0;
    }

    return salary;
  }

  String toString() {
    return "Salary Specification:\n"
        "\tEmployee Name: ${_name}\n"
        "\tBase salary: ${_baseSalary.toInt()}\n"
        "\tEach year of experience adds ${(_yearOfExperience * 2000).toInt()}\n"
        "\tEach skill adds a different bonus:\n"
        "\t\t - FLUTTER: ${computeSalary("FLUTTER").toInt()}\n"
        "\t\t - DART: ${computeSalary("DART").toInt()}\n"
        "\t\t - Other: ${computeSalary("OTHER").toInt()}\n";
  }
}

class Address {
  final String _street;
  final String _city;
  final String _zipcode;

  Address({
    required String street,
    required String city,
    required String zipcode,
  }) : _street = street,
       _city = city,
       _zipcode = zipcode;

  String get street => _street;
  String get city => _city;
  String get zipcode => _zipcode;
}


void main() {
  Empleyee e1 = Empleyee(
    name: "Jim Seanghai",
    baseSalary: 50000,
    yearOfExperience: 2,
  );
  e1._skills = ["FLUTTER", "DART", "OTHER"];

  Address a1 = Address(street: "P-16", city: "Phone Penh", zipcode: "AG11R3");
  e1._addresses.add(a1);
  print(e1);
  
}
