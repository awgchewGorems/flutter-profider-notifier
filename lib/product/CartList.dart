
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providernotifierapp/product/CartProvider.dart';

class Cartlist extends StatefulWidget {
  const Cartlist({super.key});

  @override
  State<Cartlist> createState() => _CartlistState();
}

class _CartlistState extends State<Cartlist> {
  @override
  Widget build(BuildContext context) {
    final cart=Provider.of<Cartprovider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("your cart"),),
      body: Column(
         children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context,index){
                final productid=cart.items.keys.toList()[index];
                final qty=cart.items[productid]!;
                final product=cart.products.firstWhere((p)=>p.id==productid);
                return ListTile(
                 title: Text(product.name),
                 subtitle: Text("Price:\$${product.price}X $qty"),
                 trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: ()=>cart.decreaseQuantity(String, productid), 
                      icon: const Icon(Icons.remove)
                      ),
                      Text("$qty"),
                       IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => cart.increaseQunatity(String,productid),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => cart.removeFromCart(productid),
                      ),
                  ],
                 ),
                );
              }
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text("Total:\$${cart.totalAmount.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              )
         ],
      ),
    );
  }
}