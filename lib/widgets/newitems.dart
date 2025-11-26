import 'package:flutter/material.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:shopping_app/screens/startscreen.dart';
import 'package:shopping_app/provider/items_provider.dart';
import 'package:provider/provider.dart';
class newitems extends StatefulWidget{
  const newitems({required this.categoryid,super.key});


final String categoryid;

  State<newitems> createState(){
    return _newitemsState();
  }
}
class _newitemsState extends State<newitems>{
  @override
  final titlecontroller =  TextEditingController();
  final amountcontroller = TextEditingController();

  void submit(){
    if(titlecontroller.text.isEmpty || amountcontroller.text.isEmpty){
      showDialog(context: context,
       builder: (ctx) => AlertDialog(
        title: Text('Error'),
        content: Text('Please fill in all fields',style: TextStyle(color: Color.fromARGB(255, 197, 13, 136)),),
        backgroundColor: Theme.of(context).colorScheme.background,
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        },
        child: Text('okay'),)
      ],
       ));
       return;
    }
     final newItem = itemsModel(
      id: DateTime.now().toString(),
      item: titlecontroller.text,
      amount: amountcontroller.text,
      categoryId: widget.categoryid,
    );

    Provider.of<items_provider>(context, listen: false).addItem(newItem);      //directly to provider 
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
                label: Text('Enter item',style: TextStyle(color: Colors.white, fontSize: 20),),
                hintText: 'diaper',hintStyle: TextStyle(color: Colors.white,fontSize: 16),
                border: OutlineInputBorder(),
              ),
            
            ),
         
          ),
          TextField(
            controller : amountcontroller,
            decoration: const InputDecoration(
              label: Text('Enter quantity',style: TextStyle(color: Colors.white, fontSize: 20),),
                hintText: '2 diapers',hintStyle: TextStyle(color: Colors.white,fontSize: 16),
                border: OutlineInputBorder(),
            ),
          ),
          Row(
            children: [
                 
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