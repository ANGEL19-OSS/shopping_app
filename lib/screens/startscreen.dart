import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:shopping_app/widgets/lists.dart';
import 'package:shopping_app/widgets/newcategories.dart';
import 'package:http/http.dart' as http;    
import 'dart:convert';                      //for categories


class Startscreen extends StatefulWidget{
  const Startscreen({super.key});
  @override

  State<Startscreen> createState(){
    return _StartscreenState();
  }
}

 class _StartscreenState extends State<Startscreen>{
  
 
     List<CategoryModel> categories = [
       CategoryModel( id: "1", title: "Baby ", iconCodePoint: Icons.stroller_outlined.codePoint, fontFamily: Icons.stroller_outlined.fontFamily ?? 'MaterialIcons' ),
       CategoryModel( id : "2" , title: "Diary ",iconCodePoint: Icons.local_drink_outlined.codePoint, fontFamily: Icons.local_drink_outlined.fontFamily ?? 'MaterialIcons' ),
       CategoryModel(id: "3", title: "Champagne", iconCodePoint: Icons.wine_bar.codePoint, fontFamily: Icons.wine_bar.fontFamily ?? 'MaterialIcons' )

      ];
      var isLoading = true;
      String? iserror;
      void initState(){
        super.initState();
        loadcategory();
      }

       loadcategory() async {
        final url = Uri.https('shopping-app-27a23-default-rtdb.firebaseio.com',
        'shopping-list.json',);
        final response = await http.get(url);

        if(response.statusCode >= 400){
          setState(() {
             iserror ='Failed to fetch the data! try again later';
          });
           
        }
         final Map<String , dynamic> listData = json.decode(response.body);      //fetching the data using decode
         final List<CategoryModel> loadeditems = [];
       for (final item in listData.entries) {
        loadeditems.add(
        CategoryModel(
        id: item.key,
        title: item.value['title'] ?? 'No Title',
        iconCodePoint: item.value['iconCodePoint'] ?? Icons.category.codePoint,
        fontFamily: item.value['fontFamily'] ?? Icons.category.fontFamily,
    ),
  );
        }

         setState(() {
           categories = loadeditems;
           isLoading = false;
         });
      }

      void showcategorydialog(){
          showModalBottomSheet(
          context: context,
          builder:(ctx) => newcategories( Addcategory: addcategory)
          );
        }
 
       void addcategory(CategoryModel categorymodel) async{
        await loadcategory();    

       }
       void removecategory(CategoryModel category) {
             final url = Uri.https('shopping-app-27a23-default-rtdb.firebaseio.com',
             'shopping-list/${category.id}.json');
            
            http.delete(url);
            setState(() {
              categories.remove(category);
            });
       }

             void insertCategory(int index, CategoryModel category) {
                  setState(() {
                     categories.insert(index, category);
                });
                }

       
      Widget build(BuildContext context){
        Widget content = Center(child: Text('No categories added'),);

        if(isLoading){
         content =  Center(child: CircularProgressIndicator(),);
        }
        if(iserror != null){
            content = Center(child: Text(iserror!),);
        }
        return Scaffold(
          
          appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          elevation: 0,
          toolbarHeight: 100, // Custom height to allow vertical spacing
            title: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text(
               'My shopping',
                style: GoogleFonts.bubblegumSans(
               fontSize: 30,
                color: const Color.fromARGB(255, 17, 17, 17),
        ),
      ),
      Text(
        'list',
        style: GoogleFonts.bubblegumSans(
          fontSize: 25,
          color: Colors.black,
        ),
      ),
    ],
  ),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 16.0, top: 16),
      child: IconButton(
        icon: const Icon(Icons.notification_add_rounded,size: 30,),
        onPressed: () {},
      ),
    ),
  ],
),

  body: ListView.builder(
  itemCount: categories.length,
  itemBuilder: (context, index) {
    final category = categories[index];
    return Dismissible(
        key: ValueKey(category.id),     // key must be unique
        background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        removecategory(category); // your custom remove function
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${category.title} deleted'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                insertCategory(index, category); // optional undo logic
              },
            ),
          ),
        );
      },
      child: lists(listitem: category), // your widget for displaying category
    );
  },
),


           floatingActionButton: Padding(
             padding: const EdgeInsets.fromLTRB(150, 40, 150, 80),
             child: FloatingActionButton.large(
              onPressed: (){
                showcategorydialog();
              },
              backgroundColor: Theme.of(context).colorScheme.background,
              splashColor: Color.fromARGB(255, 253, 75, 179),
              child: Icon(Icons.add,size: 60,),
              ),
           ), 
        );
        
      }
 } 
