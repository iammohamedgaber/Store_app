import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class AllProductservice {
  Future<List<ProductModel>> Allproducts() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products',
      token: null
    );

    List<ProductModel> productlist = [];
    for (int i = 0; i < data.length; i++) {
      productlist.add(ProductModel.fromjson(data[i]));
    }
    return productlist;
  }
}
