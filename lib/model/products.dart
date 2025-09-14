class Product {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  //Convert data from API(Map) to object dart
  factory Product.fromMap(Map<String, dynamic> jsonKey) {
    //return tv vea store in parameter
    return Product(
      id: jsonKey['id'],
      title: jsonKey['title'],
      price: (jsonKey['price'] as num).toDouble(), //sure it double
      description: jsonKey['description'],
      category: jsonKey['category'],
      image: jsonKey['image'],
      rating: Rating.fromMap(jsonKey['rating']),
    );
  }
}

class Rating {
  double rate;
  int count;

  Rating({required this.rate, required this.count});

  //Convert from JSON(map) to object in dart
  factory Rating.fromMap(Map<String, dynamic> jsonKey) {
    return Rating(
      rate: (jsonKey['rate'] as num).toDouble(),
      count: jsonKey['count'],
    );
  }
}
