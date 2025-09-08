import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providernotifierapp/CounterProvider.dart';
import 'package:providernotifierapp/Home.dart';
import 'package:providernotifierapp/product/CartList.dart';
import 'package:providernotifierapp/product/CartProvider.dart';
import 'package:providernotifierapp/product/ProductList.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Counterprovider()),
        ChangeNotifierProvider(create: (context) => Cartprovider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/':(context)=>Home(),
        '/product': (context) => Productlist(),
        '/cart': (context) => Cartlist(),
      },
     initialRoute: '/',
    );
  }
}