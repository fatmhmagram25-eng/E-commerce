import 'package:cloud_firestore/cloud_firestore.dart';

class CartItem {
  final String name;
  final double price;
  final String imageUrl;

  CartItem({required this.name, required this.price, required this.imageUrl});
}

class CartProvider {
  static final List<CartItem> _items = [];

  static List<CartItem> get items => _items;

  static void addItem(CartItem item) {
    _items.add(item);
  }

  static double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);

  static void clear() => _items.clear();

  // وظيفة إرسال الطلب لـ Firebase
  static Future<void> placeOrder(String userId, String userName, String phone, String address) async {
    if (_items.isEmpty) return;

    await FirebaseFirestore.instance.collection('orders').add({
      'userId': userId,
      'customerName': userName,
      'phone': phone,
      'address': address,
      'items': _items.map((e) => {
        'name': e.name,
        'price': e.price,
        'image': e.imageUrl,
      }).toList(),
      'totalPrice': totalPrice,
      'status': 'Pending', // حالة الطلب الافتراضية
      'createdAt': FieldValue.serverTimestamp(),
    });

    clear();
  }
}
