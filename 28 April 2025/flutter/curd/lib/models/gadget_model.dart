class Gadget {
  final int id;
  final String name;
  final String brand;
  final String description;

  Gadget({required this.id, required this.name, required this.brand, required this.description});

  factory Gadget.fromJson(Map<String, dynamic> json) {
    return Gadget(
      id: json['id'],
      name: json['name'],
      brand: json['brand'],
      description: json['description'] ?? '',
    );
  }
}
