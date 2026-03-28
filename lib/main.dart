import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:shop_app_flutter/product_details_page.dart';
import 'package:shop_app_flutter/home_page.dart';
//import 'package:shop_app_flutter/global_variables.dart';
import 'package:shop_app_flutter/card_provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context)=> CardProvider(),
      child: MaterialApp(
        title: 'Shopping App',
        theme: ThemeData(
          fontFamily: 'Lato',
          colorScheme: ColorScheme.fromSeed(
            seedColor:  const.fromRGBO(254, 206, 1, 1),
            primary: const Color.fromRGBO(254, 206, 1, 1),
          ),
          appBarTheme:const AppBarTheme(
            titleTextStyle: TextStyle(
              fontSize: 20,
              color: Colors.black,
            ),
          ),
          inputDecorationTheme: const InputDecorationTheme(
            hintStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            prefixIconColor: Color.fromRGBO(199, 199, 199, 1),
          ),
          textTheme: TextTheme(
            titleLarge: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24),
            titleMedium: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
            bodySmall: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        home: const  HomePage(
        ),
      ),
    );
  }
}