import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: Image.network(
          product.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => 
              Icon(Icons.error_outline, size: 50),
        ),
        title: Text(product.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.description),
            SizedBox(height: 4),
            Text(
              '${product.price} руб.',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.add_shopping_cart),
          onPressed: () {
            // TODO: Добавление в корзину
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.name} добавлен в корзину')),
            );
          },
        ),
        onTap: () {
          // TODO: Переход на страницу товара
        },
      ),
    );
  }
}