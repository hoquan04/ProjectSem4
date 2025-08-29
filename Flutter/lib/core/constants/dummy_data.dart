import 'package:btl_flutter/data/model/bundle.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/model/product.dart';
import 'package:btl_flutter/data/model/product.dart';

class Dummy {
  /// List Of Dummy Products
  static List<Product> products = [
    Product(
      name: 'Perry\'s Ice Cream Banana',
      weight: 800,
      // cover: 'https://i.imgur.com/6unJlSL.png',
      image: 'https://i.imgur.com/6unJlSL.png',
      salePrice: 13,
      price: 15,
    ),
    Product(
      name: 'Vanilla Ice Cream Banana',
      weight: 500,
      // cover: 'https://i.imgur.com/oaCY49b.png',
      image: 'https://i.imgur.com/oaCY49b.png',
      salePrice: 12,
      price: 15,
    ),
    Product(
      name: 'Meat',
      weight: 1000,
      // cover: 'https://i.imgur.com/5wghZji.png',
      image: 'https://i.imgur.com/5wghZji.png',
      salePrice: 15,
      price: 18,
    ),
  ];

  /// List Of Dummy Bundles
  static List<Bundle> bundles = [
    Bundle(
      name: 'Bundle Pack',
      cover: 'https://i.imgur.com/Y0IFT2g.png',
      itemNames: ['Onion, Oil, Salt'],
      price: 35,
      mainPrice: 50.32,
    ),
    Bundle(
      name: 'Medium Spices Pack',
      cover: 'https://i.postimg.cc/qtM4zj1K/packs-2.png',
      itemNames: ['Onion, Oil, Salt'],
      price: 35,
      mainPrice: 50.32,
    ),
    Bundle(
      name: 'Bundle Pack',
      cover: 'https://i.postimg.cc/MnwW8WRd/pack-1.png',
      itemNames: ['Onion, Oil, Salt'],
      price: 35,
      mainPrice: 50.32,
    ),
    Bundle(
      name: 'Bundle Pack',
      cover: 'https://i.postimg.cc/k2y7Jkv9/pack-4.png',
      itemNames: ['Onion, Oil, Salt'],
      price: 35,
      mainPrice: 50.32,
    ),
  ];
}
