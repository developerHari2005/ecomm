import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';
import 'package:uuid/uuid.dart';

class ProductsProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _dummyDataLoaded = false;

  List<Product> get products => [..._products];
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ProductsProvider() {
    loadProducts();
  }

  void loadProducts() {
    _isLoading = true;
    notifyListeners();

    _firestoreService.getProducts().listen(
      (products) {
        _products = products;
        _isLoading = false;
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void loadDummyData() {
    if (_dummyDataLoaded) return;
    
    _dummyDataLoaded = true;
    _isLoading = false;
    
    const uuid = Uuid();
    final sellerId1 = uuid.v4();
    final sellerId2 = uuid.v4();

    _products = [
      Product(
        id: '1',
        name: 'Wireless Headphones',
        description: 'Premium quality wireless headphones with noise cancellation and 30-hour battery life.',
        price: 2999,
        imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
        category: 'Electronics',
        stockQuantity: 50,
        sellerId: sellerId1,
        soldCount: 45,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Fitness tracking smartwatch with heart rate monitor and GPS.',
        price: 4999,
        imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
        category: 'Electronics',
        stockQuantity: 30,
        sellerId: sellerId1,
        soldCount: 38,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '3',
        name: 'Leather Jacket',
        description: 'Premium genuine leather jacket with modern design.',
        price: 5999,
        imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500',
        category: 'Fashion',
        stockQuantity: 20,
        sellerId: sellerId2,
        soldCount: 22,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '4',
        name: 'Running Shoes',
        description: 'Comfortable running shoes with advanced cushioning technology.',
        price: 3499,
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
        category: 'Sports',
        stockQuantity: 40,
        sellerId: sellerId2,
        soldCount: 55,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '5',
        name: 'Coffee Maker',
        description: 'Automatic coffee maker with programmable settings and thermal carafe.',
        price: 2499,
        imageUrl: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=500',
        category: 'Home & Kitchen',
        stockQuantity: 25,
        sellerId: sellerId1,
        soldCount: 30,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '6',
        name: 'Yoga Mat',
        description: 'Non-slip yoga mat with extra cushioning for comfort.',
        price: 899,
        imageUrl: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500',
        category: 'Sports',
        stockQuantity: 60,
        sellerId: sellerId2,
        soldCount: 42,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '7',
        name: 'Bestseller Novel',
        description: 'Award-winning fiction novel by renowned author.',
        price: 499,
        imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
        category: 'Books',
        stockQuantity: 100,
        sellerId: sellerId1,
        soldCount: 68,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '8',
        name: 'Sunglasses',
        description: 'Stylish polarized sunglasses with UV protection.',
        price: 1299,
        imageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500',
        category: 'Fashion',
        stockQuantity: 45,
        sellerId: sellerId2,
        soldCount: 36,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '9',
        name: 'Blender',
        description: 'High-power blender for smoothies and food preparation.',
        price: 1999,
        imageUrl: 'https://images.unsplash.com/photo-1585515320310-259814833e62?w=500',
        category: 'Home & Kitchen',
        stockQuantity: 35,
        sellerId: sellerId1,
        soldCount: 28,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '10',
        name: 'Face Cream',
        description: 'Anti-aging face cream with natural ingredients.',
        price: 1599,
        imageUrl: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=500',
        category: 'Beauty',
        stockQuantity: 50,
        sellerId: sellerId2,
        soldCount: 52,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '11',
        name: 'Bluetooth Speaker',
        description: 'Portable waterproof bluetooth speaker with amazing sound quality.',
        price: 1799,
        imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=500',
        category: 'Electronics',
        stockQuantity: 40,
        sellerId: sellerId1,
        soldCount: 47,
        createdAt: DateTime.now(),
      ),
      Product(
        id: '12',
        name: 'Backpack',
        description: 'Durable waterproof backpack with laptop compartment.',
        price: 1299,
        imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500',
        category: 'Fashion',
        stockQuantity: 55,
        sellerId: sellerId2,
        soldCount: 41,
        createdAt: DateTime.now(),
      ),
    ];

    notifyListeners();
  }

  Product? findById(String id) {
    try {
      return _products.firstWhere((prod) => prod.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> getProductsByCategory(String category) {
    return _products.where((prod) => prod.category == category).toList();
  }
}
