import 'package:flutter/material.dart';

import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'package:store_app/services/add_product.dart';

import 'package:store_app/widget/custom_buttom.dart';

import 'package:store_app/widget/custom_textfield.dart';

class AddProduct_page extends StatefulWidget {
 const AddProduct_page({super.key});
  static String id = 'AddProduct_page';

  @override
  State<AddProduct_page> createState() => _UpdatProductPageState();
}

class _UpdatProductPageState extends State<AddProduct_page> {
  String? productName, description, image, category;

  String? price;
  bool isloding = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloding,

      child: Scaffold(
       backgroundColor: const Color(0xFFEFF3F8),
        appBar: AppBar(
           backgroundColor: const Color(0xFF4A4A8C),
          centerTitle: true,
          title: Text(
            'Add_product',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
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
                SizedBox(height: 15),
                CustomTextfield(
                  onChanged: (data) {
                    category = data;
                  },
                  label: "Category",
                  hint: "Enter category",
                ),

                SizedBox(height: 60),
                CustomButtom(
                  onTap: () async {
                    isloding = true;
                    setState(() {});
                    try {
                      await addproduct();
                      print('Succes');
                      Navigator.pop(context, true);
                    } catch (e) {
                      print(e.toString());
                    }
                    isloding = false;
                    setState(() {});
                  },

                  namebotoom: 'Add_product',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> addproduct() async {
    await AddProduct_servic().addProduct(
      title: productName ?? '',
      price: price ?? '0',
      description: description ?? '',
      image: image ?? '',
      category: category ?? 'other',
    );
  }
}
