class Asset {
  final String id;
  final String asset_name;
  final int stock_quantity;
  final String category;

  Asset({
    required this.id,
    required this.asset_name,
    required this.stock_quantity,
    required this.category,
  });

  Asset.fromJson(Map<String, dynamic>json)
  : id = json['id'],
    asset_name = json['asset_name'],
    stock_quantity = json['stock_quantity'],
    category = json['category'];

  Map<String, dynamic> toJson() => {
    'asset_name': asset_name,
    'stock_quantity': stock_quantity,
    'category': category
  };
}
