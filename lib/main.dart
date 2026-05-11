import 'package:country_city_picker/screens/home_screens.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(CountryCityApp());
}


class CountryCityApp extends StatelessWidget {
  const CountryCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CountryCityPage(),
    );
  }
}
