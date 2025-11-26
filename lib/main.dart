import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shopping_app/provider/items_provider.dart';
import 'package:shopping_app/screens/startscreen.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create : (context) => items_provider(),
      child: Shop())                // Color(0xFFEFF1F3),
  );                       //Color.fromARGB(255, 41, 84, 57), 
}

class Shop extends StatelessWidget{
  const Shop({super.key});
  @override 
  Widget build(BuildContext context){
      return MaterialApp(
        debugShowCheckedModeBanner: false,
      title: 'groceries',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 255, 89, 147),
          surface: Color.fromARGB(255, 233, 138, 187),  
          ),
          textTheme: TextTheme(
            
          ),
          scaffoldBackgroundColor: Color.fromARGB(255, 246, 161, 198),
      ),
      home: Startscreen()
      );
    
  }
}