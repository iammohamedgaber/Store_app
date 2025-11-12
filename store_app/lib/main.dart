import 'package:flutter/material.dart';
import 'package:store_app/screns/add_product.dart';
import 'package:store_app/screns/home_page.dart';
import 'package:store_app/screns/updat_product_page.dart';

void main() {
  runApp(const Store_app());
}

class Store_app extends StatelessWidget {
  const Store_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomePage.id: (context) => HomePage(),
        UpdatProductPage.id: (context) => UpdatProductPage(),
        AddProduct_page.id: (context) => AddProduct_page(),
      },
      initialRoute: HomePage.id,
    );
  }
}
