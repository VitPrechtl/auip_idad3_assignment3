import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  Product({required this.id, required this.name, required this.price});
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final List<Product> _products = [
    Product(id: 'towel', name: 'Hotel Towel', price: 5.0),
    Product(id: 'slippers', name: 'Slippers', price: 8.0),
    Product(id: 'water', name: 'Bottled Water', price: 2.5),
    Product(id: 'soap', name: 'Luxury Soap', price: 3.5),
  ];

  final Map<String, int> _cart = {};

  void _addToCart(Product p) {
    setState(() {
      _cart[p.id] = (_cart[p.id] ?? 0) + 1;
    });
  }

  double get _total => _cart.entries.fold(0.0, (prev, e) {
        final prod = _products.firstWhere((p) => p.id == e.key);
        return prev + prod.price * e.value;
      });

  void _checkout() {
    if (_cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cart is empty')));
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Confirm payment', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Total: £${_total.toStringAsFixed(2)} for ${_cart.values.fold<int>(0, (a, b) => a + b)} items'),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                setState(() => _cart.clear());
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Purchase confirmed — items will be delivered to your room.')));
              },
              child: const Text('Pay'),
            ),
          ])
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = _cart.values.fold<int>(0, (a, b) => a + b);
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
            children: _products.map((p) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Center(child: Icon(Icons.shopping_bag, size: 48, color: Colors.grey[400])),
                      ),
                      const SizedBox(height: 8),
                      Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text('£${p.price.toStringAsFixed(2)}', style: TextStyle(color: Colors.grey[700])),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(onPressed: () => _addToCart(p), child: const Text('Add to cart')),
                      )
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton.extended(
            onPressed: _checkout,
            icon: const Icon(Icons.shopping_cart),
            label: Text('Cart (${cartCount})'),
          ),
        ),
      ],
    );
  }
}
