import 'package:flutter/material.dart';
import 'cart.dart';

class GreenShopApp extends StatelessWidget {
  const GreenShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductListScreen();
  }
}

class Product {
  final String id;
  final String name;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final List<Product> products = [
    Product(id: '1', name: 'Eco Broom', price: 12.99, image: 'assets/images/img1.jpg'),
    Product(id: '2', name: 'Green Bin', price: 8.49, image: 'assets/images/img2.jpg'),
    Product(id: '3', name: 'Community Bin', price: 4.99, image: 'assets/images/img3.jpg'),
    Product(id: '4', name: 'Household Bin', price: 6.75, image: 'assets/images/img4.jpg'),
  ];

  final List<Product> cart = [];

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart!'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green[700],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final headline = Theme.of(context).textTheme.headlineSmall;
    final bodyStyle = Theme.of(context).textTheme.bodyLarge;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Green Shop',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen(cartItems: cart)),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 10),
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        product.image,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name, style: headline),
                          const SizedBox(height: 6),
                          Text('₹${product.price.toStringAsFixed(2)}', style: bodyStyle),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => addToCart(product),
                      child: const Text("Add"),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
