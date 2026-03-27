import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/colors.dart';
import '../../core/utils/helpers.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/cart_item.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_shimmer.dart';
import '../orders/checkout_screen.dart';

// Cart Screen - Shopping cart with items
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cart = cartState.cart;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        automaticallyImplyLeading: false,
      ),
      body: cartState.isLoading
          ? ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 3,
              itemBuilder: (context, index) => const ListItemShimmer(),
            )
          : cart.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 120,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Your cart is empty',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add some products to get started',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    // Cart Items List
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          await ref.read(cartProvider.notifier).refreshCart();
                        },
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: cart.items.length,
                          itemBuilder: (context, index) {
                            final item = cart.items[index];
                            return CartItemWidget(
                              item: item,
                              onIncrement: () async {
                                final success = await ref
                                    .read(cartProvider.notifier)
                                    .updateQuantity(item.productId, item.quantity + 1);
                                
                                if (!success && context.mounted) {
                                  Helpers.showSnackbar(
                                    context,
                                    'Failed to update quantity',
                                    isError: true,
                                  );
                                }
                              },
                              onDecrement: () async {
                                final success = await ref
                                    .read(cartProvider.notifier)
                                    .updateQuantity(item.productId, item.quantity - 1);
                                
                                if (!success && context.mounted) {
                                  Helpers.showSnackbar(
                                    context,
                                    'Failed to update quantity',
                                    isError: true,
                                  );
                                }
                              },
                              onRemove: () async {
                                final confirm = await Helpers.showConfirmDialog(
                                  context,
                                  title: 'Remove Item',
                                  message: 'Remove this item from cart?',
                                  confirmText: 'Remove',
                                  cancelText: 'Cancel',
                                );

                                if (confirm) {
                                  final success = await ref
                                      .read(cartProvider.notifier)
                                      .removeFromCart(item.productId);
                                  
                                  if (success && context.mounted) {
                                    Helpers.showSnackbar(
                                      context,
                                      'Item removed from cart',
                                    );
                                  }
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ),

                    // Cart Summary
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),
                      child: SafeArea(
                        child: Column(
                          children: [
                            // Subtotal
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal (${cart.totalItems} items)',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Text(
                                  Helpers.formatCurrency(cart.total),
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            // Total
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  Helpers.formatCurrency(cart.total),
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Checkout Button
                            CustomButton(
                              text: 'Proceed to Checkout',
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const CheckoutScreen(),
                                  ),
                                );
                              },
                              icon: Icons.payment,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
