import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

var uuid = Uuid();

class CategoryModel {
  final String id;
  final String title;
  final int iconCodePoint;
  final String fontFamily;

  IconData get icon => IconData(iconCodePoint, fontFamily: fontFamily);

  CategoryModel({
    required this.id,
    required this.title,
    required this.iconCodePoint,
    required this.fontFamily,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'iconCodePoint': iconCodePoint,
      'fontFamily': fontFamily,
    };
  }

  factory CategoryModel.fromJson(String id, Map<String, dynamic> data) {
    return CategoryModel(
      id: id,
      title: data['title'],
      iconCodePoint: data['iconCodePoint'],
      fontFamily: data['fontFamily'],
    );
  }
}


class itemsModel{
  final String id;
  final String item;
  final String amount;
  final String categoryId;

  itemsModel({
    required this.id,
    required this.item,
    required this.amount,
    required this.categoryId,
  });
}