import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class MarketplacePage extends StatelessWidget {
  const MarketplacePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample product list
    final List<Product> products = [
      Product(
        id: '1',
        title: 'Evolve Payroll & HR System',
        description:
            'Complete payroll & HR solution with NHIF, NSSF, KRA tax, and compliance reports.',
        price: 'KSh 15,999.00/mo',
        category: 'HR & Payroll',
        rating: 4.8,
        reviews: 112,
        icon: Icons.business_center,
      ),
      Product(
        id: '2',
        title: 'Inventory Manager',
        description:
            'Track your stock, suppliers, and invoices easily with cloud sync.',
        price: 'KSh 12,999.00/mo',
        category: 'Inventory',
        rating: 4.5,
        reviews: 89,
        icon: Icons.shopping_bag,
      ),
      Product(
        id: '3',
        title: 'Website Builder',
        description:
            'Create professional websites with drag-and-drop templates and hosting.',
        price: 'KSh 9,999.00/mo',
        category: 'Web Tools',
        rating: 4.6,
        reviews: 67,
        icon: Icons.web,
      ),
      Product(
        id: '4',
        title: 'Business Analytics Suite',
        description:
            'Gain insights from your data with interactive dashboards and reports.',
        price: 'KSh 19,499.00/mo',
        category: 'Analytics',
        rating: 4.9,
        reviews: 145,
        icon: Icons.analytics,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C3C78),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Image.asset('assets/images/logo.JPG', height: 40),
            const SizedBox(width: 10),

            // Search bar
            Expanded(
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for software solutions...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 15),

            // Right side icons
            const Row(
              children: [
                Icon(Icons.language, color: Colors.white),
                SizedBox(width: 16),
                Icon(Icons.person, color: Colors.white),
                SizedBox(width: 16),
                Icon(Icons.shopping_cart_outlined, color: Colors.white),
              ],
            ),
          ],
        ),
      ),

      // Body
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              color: const Color(0xFF0C3C78),
              padding: const EdgeInsets.symmetric(vertical: 50),
              child: const Column(
                children: [
                  Text(
                    'Lixnet Software Marketplace',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Software solutions for your business needs',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),

            // Section Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Most Popular in Kenya',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '${products.length} products found',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            // Product Grid using ProductCard
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: products.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onAddToCart: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.title} added to cart'),
                        ),
                      );
                    },
                    onTap: () {
                      // Navigate to product details (future feature)
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
