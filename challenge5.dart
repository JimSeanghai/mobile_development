class travelTicket {
  String passenger;
  String destination;
  String travel_class;
  String discount_code;
  travelTicket(
    this.passenger,
    this.destination,
    this.travel_class,
    this.discount_code,
  );
  String toString() {
    return 
        "Passenger name: \t${passenger}\n"
        "Destination: \t\t${destination}\n"
        "Travel Class: \t\t${travel_class}\n"
        "Discount Code: \t\t${discount_code}";
  }
}

void main() {
  travelTicket t1 = travelTicket(
    "Mr. Jim Seanghai",
    "China",
    "Business Class",
    "no discount",
  );
  print(t1);
}
