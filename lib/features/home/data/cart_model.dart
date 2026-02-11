import 'package:flutter/cupertino.dart';

class CartModel {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;

  CartModel(
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    // this.rating,
  );

  @factory
  static CartModel fromJson(Map<String, dynamic> json) {
    return CartModel(
      json['id'],
      json['title'],
      (json['price']) is int
          ? double.parse(json['price'].toString())
          : json['price'],
      json['description'],
      json['category'],
      json['image'],
      // json['rating'],
    );
  }
}

class Rating {
  double? rate;
  int? count;

  Rating(this.rate, this.count);

  @factory
  Rating fromJson(Map<String, dynamic> json) {
    return Rating(json['rate'], json['count']);
  }
}

// {
// "id": 1,
// "title": "Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops",
// "price": 109.95,
// "description": "Your perfect pack for everyday use and walks in the forest. Stash your laptop (up to 15 inches) in the padded sleeve, your everyday",
// "category": "men's clothing",
// "image": "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png",
// "rating": {
// "rate": 3.9,
// "count": 120
// }
// }
