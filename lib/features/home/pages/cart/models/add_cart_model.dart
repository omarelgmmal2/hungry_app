class CartData {
  CartData({
    required this.items,
  });
  late final List<AddCartModel> items;

  CartData.fromJson(Map<String, dynamic> json){
    items = List.from(json['items']).map((e)=>AddCartModel.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['items'] = items.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class AddCartModel {
  AddCartModel({
    required this.productId,
    required this.quantity,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });
  late final int productId;
  late final int quantity;
  late final double spicy;
  late final List<int> toppings;
  late final List<int> sideOptions;

  AddCartModel.fromJson(Map<String, dynamic> json){
    productId = json['product_id'];
    quantity = json['quantity'];
    spicy = json['spicy'];
    toppings = List.castFrom<dynamic, int>(json['toppings']);
    sideOptions = List.castFrom<dynamic, int>(json['side_options']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['product_id'] = productId;
    _data['quantity'] = quantity;
    _data['spicy'] = spicy;
    _data['toppings'] = toppings;
    _data['side_options'] = sideOptions;
    return _data;
  }
}