class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final ratingmodel rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });
  factory ProductModel.fromjson(jsonData) {
    return ProductModel(
      id: jsonData['id'],
      title: jsonData['title'],
     price: double.tryParse(jsonData['price'].toString()) ?? 0.0,


      description: jsonData['description'],
      category: jsonData['category'],
      image: jsonData['image'],
      rating: ratingmodel.fromjson(jsonData['rating']??{}),
    );
  }
}

class ratingmodel {
  final double rate;
  final int count;
  ratingmodel({required this.rate, required this.count});

  factory ratingmodel.fromjson(jsonData) {
    return ratingmodel(
rate: double.tryParse(jsonData['rate'].toString()) ?? 0.0,

      count: (jsonData['count']??0),
    );
  }
}
