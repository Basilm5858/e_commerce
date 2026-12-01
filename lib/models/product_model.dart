class ProductModel {
  final bool status;
  final String message;
  final List<Data> data;

  new({required this.status, required this.message, required this.data});
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<Data>(
          (item) => Data(
            id: item["id"],
            price: item["price"],
            name: item["name"],
            image: item["image"],
            description: item["description"],
          ),
        )
        .toList();
    return ProductModel(
      status: json["status"],
      message: json["message"],
      data: tempList,
    );
  }
}

class Data {
  final int id;
  final num price;
  final String name;
  final String image;
  final String description;

  new({
    required this.id,
    required this.price,
    required this.name,
    required this.image,
    required this.description,
  });
}
