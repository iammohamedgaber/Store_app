// import 'package:flutter/material.dart';
// import 'package:store_app/models/product_model.dart';
// import 'package:store_app/screns/updat_product_page.dart';

// class custom_card extends StatefulWidget {
//   custom_card({super.key, required this.product});

//   final ProductModel product;

//   @override
//   State<custom_card> createState() => _custom_cardState();
// }

// class _custom_cardState extends State<custom_card> {
//   bool isfivort = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.pushNamed(
//           context,
//           UpdatProductPage.id,
//           arguments: widget.product,
//         );
//       },
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey,
//                   blurRadius: 10,
//                   offset: Offset(5, 5),
//                 ),
//               ],
//             ),
//             child: Card(
//               elevation: 8,
//               color: const Color.fromARGB(255, 21, 1, 1),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 12,
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.product.title,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         color: Colors.black87,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 5),
            
//                     Text(
//                       "\$${widget.product.price}",
//                       style: const TextStyle(
//                         color: Colors.green,
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
            
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             widget.product.description,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               color: Colors.grey,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ),
//                         IconButton(
//                           icon: Icon(
//                             Icons.favorite,
//                             color: isfivort
//                                 ? Colors.red
//                                 : const Color.fromRGBO(
//                                     96,
//                                     125,
//                                     139,
//                                     0.763,
//                                   ).withValues(alpha: 0.4),
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               isfivort = !isfivort;
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
      
//           Positioned(
//             left: 70,
//             top: -60,
//             child: Image.network(
//               widget.product.image,
//               height: 130,
//               width: 100,
//               fit: BoxFit.contain,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/screns/updat_product_page.dart';

class custom_card extends StatefulWidget {
  custom_card({super.key, required this.product});

  final ProductModel product;

  @override
  State<custom_card> createState() => _custom_cardState();
}

class _custom_cardState extends State<custom_card> {
  bool isfivort = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          UpdatProductPage.id,
          arguments: widget.product,
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.5),
                  blurRadius: 12,
                  offset: const Offset(4, 4),
                ),
              ],
            ),
            child: Card(
              elevation: 6,
              color: const Color(0xFF1E1E2C), 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white, 
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "\$${widget.product.price}",
                      style: const TextStyle(
                        color: Colors.greenAccent, 
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey[300], 
                              fontSize: 14,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.favorite,
                            color: isfivort
                                ? Colors.redAccent
                                : Colors.grey.withValues(alpha: 0.6),
                          ),
                          onPressed: () {
                            setState(() {
                              isfivort = !isfivort;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 70,
            top: -60,
            child: Image.network(
              widget.product.image,
              height: 130,
              width: 100,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

