import 'package:api_practice/crud/product_card.dart';
import 'package:api_practice/crud/product_controller.dart';
import 'package:flutter/material.dart';

class CrudHomePage extends StatefulWidget {
  const CrudHomePage({super.key});

  @override
  State<CrudHomePage> createState() => _CrudHomePageState();
}

class _CrudHomePageState extends State<CrudHomePage> {
  ProductController productController = ProductController();

  Future fetchData() async {
    await productController.fetchProduct();
    setState(() {});
  }

  void productDialog({
    String? name,
    String? img,
    int? qty,
    int? price,
    String? id,
    required bool isUpdate,
  }) {
    TextEditingController nameController = TextEditingController(text: name);
    TextEditingController imgController = TextEditingController(text: img);
    TextEditingController qtyController = TextEditingController(
      text: qty != null ? qty.toString() : '',
    );
    TextEditingController priceController = TextEditingController(
      text: price != null ? price.toString() : '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isUpdate ? 'Update Data' : 'Add Product'),
        content: Column(
          spacing: 10,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Product Name'),
            ),
            TextField(
              controller: imgController,
              decoration: InputDecoration(labelText: 'Product Image'),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: 'Product Price'),
            ),
            TextField(
              controller: qtyController,
              decoration: InputDecoration(labelText: 'Product Quantity'),
            ),
            Divider(thickness: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    int parsedQty = int.tryParse(qtyController.text) ?? 0;
                    int parsedPrice = int.tryParse(priceController.text) ?? 0;
                    isUpdate
                        ? await productController.updateProduct(
                            nameController.text,
                            imgController.text,
                            parsedQty,
                            parsedPrice,
                            id.toString(),
                          )
                        : await productController.CreateProduct(
                            nameController.text,
                            imgController.text,
                            parsedQty,
                            parsedPrice,
                          );
                    fetchData();
                    Navigator.pop(context);
                  },
                  child: Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Crud Product',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              itemCount: productController.product.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.66,
              ),
              itemBuilder: (context, index) {
                var product = productController.product[index];
                return ProductCard(
                  product: product,
                  onDelete: () async {
                    final value = await productController.DeleteProduct(
                      product.sId.toString(),
                    );
                    if (value) {
                      await fetchData();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Successfully Deleted')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Something Wrong')),
                      );
                    }
                  },
                  onUpdate: () {
                    productDialog(
                      isUpdate: true,
                      name: product.productName,
                      id: product.sId,
                      img: product.img,
                      price: product.unitPrice,
                      qty: product.qty,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog(isUpdate: false);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
