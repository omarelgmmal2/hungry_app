class GetCartData {
  final int id;
  final String totalPrice;
  final List<CartModel> items;

  GetCartData({
    required this.id,
    required this.totalPrice,
    required this.items,
  });

  factory GetCartData.fromJson(Map<String, dynamic> json) {
    return GetCartData(
      id: json['id'] ?? 0,
      totalPrice: json['total_price'] ?? "0",
      items: (json['items'] as List<dynamic>?)?.map((e) => CartModel.fromJson(e)).toList() ?? [],
    );
  }
}

class CartModel {
  final int itemId;
  final int productId;
  final String name;
  final String image;
  final int quantity;
  final String price;
  final String spicy;
  final List<Topping> toppings;
  final List<SideOption> sideOptions;

  CartModel({
    required this.itemId,
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      itemId: json['item_id'] ?? 0,
      productId: json['product_id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
      quantity: json['quantity'] ?? 1,
      price: json['price'] ?? "0",
      spicy: json['spicy'] ?? "0",
      toppings: (json['toppings'] as List<dynamic>?)?.map((e) => Topping.fromJson(e)).toList() ?? [],
      sideOptions: (json['side_options'] as List<dynamic>?)?.map((e) => SideOption.fromJson(e)).toList() ?? [],
    );
  }
}

class Topping {
  final int id;
  final String name;
  final String image;

  Topping({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Topping.fromJson(Map<String, dynamic> json) {
    return Topping(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
    );
  }
}

class SideOption {
  final int id;
  final String name;
  final String image;

  SideOption({
    required this.id,
    required this.name,
    required this.image,
  });

  factory SideOption.fromJson(Map<String, dynamic> json) {
    return SideOption(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
