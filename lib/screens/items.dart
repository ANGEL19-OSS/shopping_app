import 'package:flutter/material.dart';
import 'package:shopping_app/data/categoriesdata.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:shopping_app/screens/startscreen.dart';
import 'package:shopping_app/widgets/itemslists.dart';
import 'package:shopping_app/widgets/newitems.dart';
import 'package:shopping_app/widgets/lists.dart';
import 'package:shopping_app/provider/items_provider.dart';
import 'package:provider/provider.dart';

class items extends StatefulWidget{
  const items({required this.categoryId,required this.model,super.key});
  final String categoryId;
  final CategoryModel model;
  @override
  
  State<items> createState(){
    return _itemsState();
  }
}

class _itemsState extends State<items>{
  @override
  void showitemdialog(){
    showModalBottomSheet(
      context: context,
       builder:(ctx)=>  newitems(categoryid: widget.categoryId,));
  }
   
  
  Widget build(BuildContext context){
     final itemsProvider = Provider.of<items_provider>(context);
     final categoryItems = itemsProvider.getItemsByCategory(widget.categoryId);

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.model.title)),
          
          body: ListView.builder(
          itemCount: categoryItems.length,
          itemBuilder: (ctx, index) =>
          itemslists(listitem: categoryItems[index],),
          ),
          
           floatingActionButton: Padding(
             padding: const EdgeInsets.fromLTRB(150, 40, 150, 80),
             child: FloatingActionButton.large(
              onPressed: (){
                showitemdialog();
              },
              backgroundColor: Theme.of(context).colorScheme.background,
              splashColor: Color.fromARGB(255, 253, 75, 179),
              child: Icon(Icons.add,size: 60,),
              ),
           ), 
        
      );
        
  }
}