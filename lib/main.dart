import 'package:crude_in_list/more_screen/add_new_details.dart';
import 'package:crude_in_list/more_screen/splase_screen.dart';
import 'package:crude_in_list/provider_screen/single_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => SingleProvider()),
    ],
      child:MaterialApp(
        debugShowCheckedModeBanner: false,
        home:SplaseScreen(),
    ),
    );
  }
}
