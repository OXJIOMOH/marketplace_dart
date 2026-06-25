import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Получение потока списка товаров (в реальном времени)
  Stream<List<Product>> getProducts() {
    return _firestore.collection('products').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }

  // Получение одного товара по ID
  Future<Product?> getProduct(String id) async {
    final doc = await _firestore.collection('products').doc(id).get();
    if (doc.exists) {
      return Product.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }

  // Добавление нового товара
  Future<void> addProduct(Product product) async {
    await _firestore.collection('products').add(product.toFirestore());
  }
}