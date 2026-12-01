class CartModel {
  final bool status;
  final String message;
  final List<Dataa> data;

  new({required this.status, required this.message, required this.data});
  factory CartModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<Dataa>(
          (item) => Dataa(
            id: item["id"],
            productId: item["productId"],
            quantity: item["quantity"],
            price: item["price"],
            productName: item["productName"],
            image: item["image"],
            description: item["description"],
          ),
        )
        .toList();
    return CartModel(
      status: json["status"],
      message: json["message"],
      data: tempList,
    );
  }
}

class Dataa {
  final int id;
  final int productId;
  final int quantity;
  final num price;
  final String productName;
  final String image;
  final String description;

  new({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.productName,
    required this.image,
    required this.description,
  });
}
