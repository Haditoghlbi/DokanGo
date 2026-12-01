import 'package:flutter/material.dart';

import '../models/cart_model.dart';
import '../models/product.dart';
import '../models/store.dart';

class CartSheet extends StatelessWidget {
  final CartModel cart;
  final List<Product> products;
  final List<Store> stores;

  const CartSheet({
    super.key,
    required this.cart,
    required this.products,
    required this.stores,
  });

  String storeNameFor(String storeId) {
    for (final store in stores) {
      if (store.id == storeId) {
        return store.name;
      }
    }

    return 'Local store';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        final cartProducts = products
            .where((product) => cart.quantityFor(product.id) > 0)
            .toList();

        final subtotal = cart.subtotalFor(products);

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.82,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Your Cart',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (cartProducts.isEmpty)
                    const Expanded(
                      child: Center(child: Text('Your cart is empty')),
                    )
                  else
                    Expanded(
                      child: ListView.separated(
                        itemCount: cartProducts.length,
                        separatorBuilder: (_, _) => const Divider(height: 24),
                        itemBuilder: (context, index) {
                          final product = cartProducts[index];
                          final quantity = cart.quantityFor(product.id);

                          return Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  product.imagePath,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      storeNameFor(product.storeId),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    Text(
                                      '\$${(product.price * quantity).toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Color(0xFF287A55),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => cart.remove(product),
                                icon: const Icon(Icons.remove),
                              ),
                              Text('$quantity'),
                              IconButton(
                                onPressed: () => cart.add(product),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Subtotal',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\$${subtotal.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF287A55),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                      onPressed: cartProducts.isEmpty
                          ? null
                          : () {
                              showDialog<void>(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: const Text('Checkout'),
                                    content: const Text(
                                      'continue with the checkout process. ',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                        },
                                        child: const Text('Cancel'),
                                      ),
                                      FilledButton(
                                        onPressed: () {
                                          cart.clear();
                                          Navigator.pop(dialogContext);
                                          Navigator.pop(context);
                                        },
                                        child: const Text('Finish'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                      child: const Text('Checkout'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
