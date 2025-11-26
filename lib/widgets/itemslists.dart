import 'package:flutter/material.dart';
import 'package:shopping_app/model/categories.dart';
import 'package:google_fonts/google_fonts.dart';

class itemslists extends StatelessWidget{
  const itemslists({required this.listitem , super.key});

  final itemsModel listitem;
  

  Widget build(BuildContext context){
    return Center(
          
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
                               child:   Text(listitem.item,
                               style: GoogleFonts.bubblegumSans(
                                  textStyle: TextStyle( fontSize: 25,color: Colors.white)
                                 ),)
                            ),
                            SizedBox(width: 40,),
                            Column(
                            children: [
                              Text(listitem.amount,textAlign: TextAlign.start,  
                                 style: GoogleFonts.bubblegumSans(
                                  textStyle: TextStyle( fontSize: 19,color: Colors.white)
                                 ),),
                            ]
                            )
                            ] 
                                 
                              )     
                             ]
                            ),
                          ),   
                         ),
              ),
                     ),
                   );
  }
}