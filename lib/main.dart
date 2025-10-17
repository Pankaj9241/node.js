import 'package:api_calling_new/home_screen.dart';
import 'package:api_calling_new/provider_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MultiProvider(providers:[ChangeNotifierProvider(create: (context) => ProviderScreen(),)],child: MyApp(),));
 }
 class MyApp extends StatelessWidget {
   const MyApp({super.key});

   @override
   Widget build(BuildContext context) {
     return MaterialApp(
       home:HomeScreen() ,
     );
   }
 }
