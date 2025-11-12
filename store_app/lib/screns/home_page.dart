import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/screns/add_product.dart';
import 'package:store_app/screns/updat_product_page.dart';
import 'package:store_app/services/all_product.dart';

import 'package:store_app/widget/custom_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static String id = 'HomePage';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F5),
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.add_shopping_cart,color: Color(0xFFF2F2F5),)),
        ],
        backgroundColor: const Color(0xFF1E1E2C),
        centerTitle: true,
        title: Text('Store_app', style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFF2F2F5),)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 100),
        child: FutureBuilder<List<ProductModel>>(
          future: AllProductservice().Allproducts(),

          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<ProductModel> products = snapshot.data!;
              return GridView.builder(
                itemCount: products.length,
                clipBehavior: Clip.none,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 80,
                ),
                itemBuilder: (context, index) {
                  return custom_card(product: products[index]);
                },
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF805A5A),
        elevation: 0.8,

        onPressed: () {
          Navigator.pushNamed(context, AddProduct_page.id);
        },
        child: const Icon(Icons.add, color: Color(0xFFEFEFEF)),
      ),
    );
  }
}
