class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void display() {
    print('ID: $id, Name: $name, Price: \$${price}');
  }
}

void main() {
  List<House> houses = [
    House(1, 'Green Villa', 150000),
    House(2, 'Blue Palace', 250000),
    House(3, 'Red Cottage', 180000),
  ];

  for (var house in houses) {
    house.display();
  }
}
