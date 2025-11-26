

import 'package:flutter/material.dart';
import 'package:shopping_app/model/categories.dart';
class items_provider with ChangeNotifier{
      

  final Listitems = [
                                   //dummy data 
    itemsModel(
   id: "1",

   
   item:"yoghurt" ,
   amount: "strawberry,4",
   categoryId: "1"),

   itemsModel(
    id: '2',
   item: "Milk",
    amount: "2%",
   categoryId: "1",
   
   ),

    itemsModel(
      id: '3',
     item: "Avacoda", 
     amount: "2",
     categoryId: "3"),

    
];

List<itemsModel> get allItems => [...Listitems];   
    //get method 
    void addItem(itemsModel item) {
    Listitems.add(item);
    notifyListeners();
  }
List<itemsModel> getItemsByCategory(String categoryId) {
  return Listitems.where((item) => item.categoryId == categoryId).toList();
}


}