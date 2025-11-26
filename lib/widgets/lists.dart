import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping_app/data/categoriesdata.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:shopping_app/screens/items.dart';
import 'package:shopping_app/screens/startscreen.dart';

class lists extends StatelessWidget{
  lists({super.key, required this.listitem});
  final  CategoryModel listitem;
  
  void whichcategory(BuildContext context){
        Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => items(
          categoryId: listitem.id,
          model: listitem,
        ),
      ),
    );
    }

  @override
  Widget build(BuildContext context){
    
    
    return InkWell(
      splashColor: Color.fromARGB(255, 245, 55, 143),
      onTap: (){
       
         whichcategory(context);
         
      },
        child:  Center(
          
            child: Padding(
            
              padding: const EdgeInsets.fromLTRB(30, 20, 30, 30),
          
              child : SingleChildScrollView(
                child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(30)),
                
                 child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30,vertical: 30),
                   child: Stack(
                    children: [
                     Column(
                         children: [
                              Container(
                                height: 50,
                                width:  double.infinity,
                                color: Theme.of(context).colorScheme.surface,
                              )
                            ]     
                              ),
                         Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),color:Theme.of(context).colorScheme.onBackground),
                              height: 50,
                              width: 50,
                              child:Icon(
                        IconData(listitem.iconCodePoint, fontFamily: listitem.fontFamily),
                           size: 30,
                           )

                            ),
                            SizedBox(width: 20,),
                             Text(listitem.title,textAlign: TextAlign.start,  
                                 style: GoogleFonts.bubblegumSans(
                                  textStyle: TextStyle( fontSize: 25,color: Colors.white)
                                 ),),
                                 ],
                              )     
                             ]
                            ),
                          ),   
                         ),
              ),
                     ),
                   ),
                );   
              }
            }