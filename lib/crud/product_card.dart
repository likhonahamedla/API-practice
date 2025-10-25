import 'package:flutter/material.dart';

import 'model/product_model.dart';

class ProductCard extends StatelessWidget {
  final Data product;
  final VoidCallback onDelete;
  final VoidCallback onUpdate;
  ProductCard({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(height: 150, child: Image.network(product.img.toString())),
          Text(
            product.productName.toString(),
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          Text(
            'Price:\$${product.unitPrice} || qty:${product.qty}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: onUpdate,
                icon: Icon(Icons.edit, color: Colors.teal, size: 25),
              ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete, color: Colors.red, size: 25),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
