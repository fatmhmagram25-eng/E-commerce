import 'package:flutter/material.dart';
import 'cart_provider.dart';
import 'cart_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> product;
  const ProductDetailsScreen({super.key, required this.product});

  final Color primaryBlue = const Color(0xFF1F41BB);

  @override
  Widget build(BuildContext context) {
    String name = product['name'] ?? product['Name'] ?? 'No Name';
    String price = (product['price'] ?? product['Price'] ?? '0').toString();
    
    // البحث عن الصورة بشكل مرن جداً
    String imageUrl = product['imageUrl'] ?? product['image'] ?? product['Image'] ?? product['img'] ?? '';
    if (imageUrl.isEmpty) {
      product.forEach((key, value) {
        if (value is String && value.startsWith('http')) {
          imageUrl = value;
        }
      });
    }
    
    String description = product['description'] ?? product['Description'] ?? 'No description available for this luxury item.';

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Center(
                        child: CircularProgressIndicator(color: primaryBlue),
                      ),
                      errorWidget: (context, url, error) =>
                          Icon(Icons.broken_image, size: 100, color: primaryBlue),
                    )
                  : Container(color: const Color(0xFFFDF5F2), child: Icon(Icons.checkroom_rounded, size: 100, color: primaryBlue)),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                      ),
                      Text(
                        "$price SAR",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBlue),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text("Condition: Excellent", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 30),
                  const Text(
                    "DESCRIPTION",
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 14),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.black54, fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  CartProvider.addItem(CartItem(
                    name: name,
                    price: double.tryParse(price) ?? 0.0,
                    imageUrl: imageUrl,
                  ));
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child: Text(
                      "ADD TO BAG",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
