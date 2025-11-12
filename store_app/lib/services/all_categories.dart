import 'package:store_app/helper/api.dart';

class AllCategoriesServic {
  Future<List<dynamic>> getAllcateogires() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/categories',
    );

    return data;
  }
}
