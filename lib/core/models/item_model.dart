import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';

import '../config/gen/assets.gen.dart';

class ItemModel {

  final AssetGenImage image;
  final String itemName;
  final String price;
  final String? describe;

  ItemModel({
    required this.image,
    required this.itemName,
    required this.price,
     this.describe,
    
  });
}
List<ItemModel> items=[
  ItemModel(image: Assets.images.apple, itemName: "Red Apple", price: "\$5.99", describe: "1kg,priceg"),
  ItemModel(image: Assets.images.banana, itemName: "Orginal Banana", price: "\$ 5,99", describe: "1kg,priceg"),
  ItemModel(image: Assets.images.banana, itemName: "Po banana", price: "\$ 4,99", describe: "1 pcs,priceg"),
  ItemModel(image: Assets.images.avocado, itemName: "Avocado Bowl", price: "\$24", describe: "1 pcs,priceg"),
  ItemModel(image: Assets.images.salamon, itemName: "Salamon", price: "\$50", describe: "1kg,priceg"),
];

