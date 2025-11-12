import 'package:flutter/material.dart';

import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product.dart';
import 'package:store_app/widget/custom_buttom.dart';

import 'package:store_app/widget/custom_textfield.dart';

class UpdatProductPage extends StatefulWidget {
  const UpdatProductPage({super.key});
  static String id = 'UpdatProductPage';

  @override
  State<UpdatProductPage> createState() => _UpdatProductPageState();
}

class _UpdatProductPageState extends State<UpdatProductPage> {
  String? productName, description, image;

  String? price;
  bool isloding = false;

  @override
  Widget build(BuildContext context) {
    ProductModel produc =
        ModalRoute.of(context)?.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isloding,

      child: Scaffold(
                backgroundColor: const Color(0xFFF2F2F8),

        appBar: AppBar(
            backgroundColor: const Color(0xFF4A4A8C),
          centerTitle: true,
          title: Text(
            'Update_product',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Container(
              
              child: Column(
                children: [
                  SizedBox(height: 80),
              
                  CustomTextfield(
                    onChanged: (data) {
                      productName = data;
                    },
                    label: "product Name",
                    hint: "product Name",
                  ),
                  SizedBox(height: 15),
                  CustomTextfield(
                    onChanged: (data) {
                      description = data;
                    },
                    label: "description",
                    hint: 'description',
                  ),
                  SizedBox(height: 15),
                  CustomTextfield(
                    onChanged: (data) {
                      price = data;
                    },
                    textInputType: TextInputType.number,
                    label: "price",
                    hint: "price",
                  ),
                  SizedBox(height: 15),
                  CustomTextfield(
                    onChanged: (data) {
                      image = data;
                    },
                    label: "image",
                    hint: "image",
                  ),
                  SizedBox(height: 60),
                  CustomButtom(
                    
                    onTap: () async {
                      isloding = true;
                      setState(() {});
                      try {
                        await updateproduct(produc);
                        print('Succes');
                        Navigator.pop(context, true);
                      } catch (e) {
                        print(e.toString());
                      }
                      isloding = false;
                      setState(() {});
                    },
              
                    namebotoom: 'Updat',
                    
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateproduct(ProductModel produc) async {
    await UpdateProductservices().updateProduct(
      id: produc.id,
      title: productName == null ? produc.title : productName!,
      price: (price ?? produc.price)?.toString() ?? '0',
      description: description == null ? produc.description : description!,
      image: image == null ? produc.image : image!,
      category: produc.category,
    );
  }
}
