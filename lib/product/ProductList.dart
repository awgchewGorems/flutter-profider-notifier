
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providernotifierapp/product/CartProvider.dart';
class Productlist extends StatefulWidget {
  const Productlist({super.key});

  @override
  State<Productlist> createState() => _ProductlistState();
}

class _ProductlistState extends State<Productlist> {
  @override
  Widget build(BuildContext context) {
    final cart=Provider.of<Cartprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.pushNamed(context, '/cart');
            },
             icon: const Icon(Icons.shopping_cart)
             )
        ],
      ),
      body: ListView.builder(
        itemCount: cart.products.length,
        itemBuilder: (context,index){
          final product=cart.products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text("\$${product.price}"),
            trailing: ElevatedButton(
              onPressed: (){
                cart.addToCart(product.id);
              }, 
              child: const Text("Add +")
              ),
          );
        }
        ),
    );
  }
}