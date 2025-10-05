import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/product.dart';
import '../models/order.dart' as order_model;

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Stream<List<Product>> getProducts() {
    return _firestore.collection('products').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<Product?> getProductById(String productId) async {
    final doc = await _firestore.collection('products').doc(productId).get();
    if (doc.exists) {
      return Product.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  Stream<List<Product>> getProductsByCategory(String category) {
    return _firestore
        .collection('products')
        .where('category', isEqualTo: category)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<String> createOrder(order_model.Order order) async {
    final docRef = await _firestore.collection('orders').add(order.toMap());
    return docRef.id;
  }

  Stream<List<order_model.Order>> getUserOrders(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => order_model.Order.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _firestore.collection('orders').doc(orderId).update({
      'status': status,
    });
  }

  Future<String> uploadProductImage(File imageFile, String productId) async {
    try {
      final ref = _storage.ref().child('products/$productId.jpg');
      await ref.putFile(imageFile);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<String> addProduct(Product product) async {
    final docRef = await _firestore.collection('products').add(product.toMap());
    return docRef.id;
  }

  Future<void> updateProduct(String productId, Product product) async {
    await _firestore.collection('products').doc(productId).update(product.toMap());
  }

  Future<void> deleteProduct(String productId) async {
    await _firestore.collection('products').doc(productId).delete();
    try {
      await _storage.ref().child('products/$productId.jpg').delete();
    } catch (e) {
      // Image might not exist, continue
    }
  }

  Stream<List<Product>> getSellerProducts(String sellerId) {
    return _firestore
        .collection('products')
        .where('sellerId', isEqualTo: sellerId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Stream<List<order_model.Order>> getSellerOrders(String sellerId) async* {
    final products = await _firestore
        .collection('products')
        .where('sellerId', isEqualTo: sellerId)
        .get();
    
    final productIds = products.docs.map((doc) => doc.id).toList();
    
    if (productIds.isEmpty) {
      yield [];
      return;
    }

    yield* _firestore
        .collection('orders')
        .snapshots()
        .asyncMap((snapshot) async {
      final orders = <order_model.Order>[];
      
      for (var doc in snapshot.docs) {
        final order = order_model.Order.fromMap(doc.data(), doc.id);
        final hasSellerProduct = order.items.any(
          (item) => productIds.contains(item.productId),
        );
        
        if (hasSellerProduct) {
          orders.add(order);
        }
      }
      
      orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return orders;
    });
  }
}
