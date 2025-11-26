import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:http/http.dart' as http;

class newcategories extends StatefulWidget{
  const newcategories({super.key,required this.Addcategory});
  @override 
final void Function(CategoryModel categoryModel)  Addcategory;

  @override
  State<newcategories> createState() => _newcategoriesState();
}

class _newcategoriesState extends State<newcategories> {
  @override
  
  final List<IconData> icons = [
    Icons.fastfood,
    Icons.shopping_cart,
    Icons.directions_car,
    Icons.home,
    Icons.school,
    Icons.flight,
    Icons.favorite,
    Icons.fitness_center,
    Icons.music_note,
    Icons.work,
  ];
  
  IconData ? selectedicon;      //stored the selected icon
    void initState() {
    super.initState();
    selectedicon = icons.first; 
  }
 final titlecontroller =  TextEditingController();

 void submit()async {
  if(titlecontroller.text.isEmpty || selectedicon == null){
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text('Invalid '),
      content: Text('Please enter valid data',style: TextStyle(color: Color.fromARGB(255, 197, 13, 136)),),
      backgroundColor: Theme.of(context).colorScheme.background,
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        },
        child: Text('okay'),)
      ],
    ),
    );
    return ;
  }
    final category = CategoryModel(
    id: uuid.v4(),
    title: titlecontroller.text,
    iconCodePoint: selectedicon!.codePoint,
    fontFamily: selectedicon!.fontFamily ?? 'MaterialIcons'
  );

 final url = Uri.https(                               //defining the http
  'shopping-app-27a23-default-rtdb.firebaseio.com',
  'shopping-list.json',
);

  print('🚀 Sending data to Firebase...');
  print('URL: $url');

  final response = await http.post(url , 
  headers: {
    'Content-Type': 'application/json',
  },
 body: json.encode({
  'title': category.title,
  'iconCodePoint': category.iconCodePoint,
  'fontFamily': category.fontFamily
  
}),


  );

  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');

  if(!context.mounted){
    return;
  }
  widget.Addcategory(category);
  Navigator.pop(context);
 }
 
  
  @override 
  Widget build(BuildContext context){
    return  Center(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: TextField(
              controller: titlecontroller,
              decoration:const  InputDecoration(
                label: Text('Enter category',style: TextStyle(color: Colors.white, fontSize: 20),),
                hintText: 'formula',hintStyle: TextStyle(color: Colors.white,fontSize: 16),
                border: OutlineInputBorder(),
              ),
            
            ),
         
          ),
          Row(
            children: [
                  Padding(
                    padding: const EdgeInsets.all(27.0),
                    child: DropdownButton(
                             
                              value: selectedicon,
                              
                              elevation: 8,
                              items : icons.map((IconData icons) {
                               return  DropdownMenuItem<IconData>(
                                child: Icon(icons),
                                value: icons);
                               } ).toList(),
                               onChanged: (IconData?  value){
                                setState(() {
                                  selectedicon = value!;
                                });   
                               }
                            ),
                  ),
                  const SizedBox(width: 20,),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ElevatedButton(
                    
                     style: ElevatedButton.styleFrom(backgroundColor : Theme.of(context).colorScheme.background,),
                   
                    onPressed: (){
                      submit();
                    },
                     child: Text('submit'),
                     ),
                  ),
                  const SizedBox(width: 20,),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ElevatedButton(
                    
                     style: ElevatedButton.styleFrom(backgroundColor : Theme.of(context).colorScheme.background,),
                   
                    onPressed: (){
                      Navigator.pop(context);
                    },
                     child: Text('cancel'),
                     ),
                  ),
            ],
          )
         
        ],
      
      ),
    );
  }
}