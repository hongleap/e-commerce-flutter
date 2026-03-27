import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/colors.dart';
import '../../core/utils/helpers.dart';
import '../../providers/cart_provider.dart';
import '../../providers/orders_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'order_success_screen.dart';

// Checkout Screen - Place order with shipping address
class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_formKey.currentState!.validate()) {
      final cart = ref.read(cartProvider).cart;
      
      // Prepare shipping address object
      final shippingAddress = {
        'street': _addressController.text,
        'phone': _phoneController.text,
        'notes': _notesController.text.isNotEmpty ? _notesController.text : null,
      };

      final result = await ref.read(ordersProvider.notifier).createOrder(
        shippingAddress: shippingAddress,
        paymentMethod: 'cash_on_delivery',
      );

      if (!mounted) return;

      if (result['success']) {
        // Clear cart
        await ref.read(cartProvider.notifier).clearCart();
        
        // Navigate to success screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => OrderSuccessScreen(order: result['order']),
          ),
        );
      } else {
        Helpers.showSnackbar(
          context,
          result['message'] ?? 'Failed to place order',
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);
    final ordersState = ref.watch(ordersProvider);
    final cart = cartState.cart;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Summary Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Summary',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Items (${cart.totalItems})'),
                          Text(Helpers.formatCurrency(cart.total)),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            Helpers.formatCurrency(cart.total),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Shipping Information
              Text(
                'Shipping Information',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: 'Delivery Address',
                hint: 'Enter your full address',
                controller: _addressController,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Address is required';
                  }
                  return null;
                },
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: 'Phone Number',
                hint: 'Enter your phone number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Phone number is required';
                  }
                  return null;
                },
                prefixIcon: const Icon(Icons.phone_outlined),
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: 'Order Notes (Optional)',
                hint: 'Any special instructions',
                controller: _notesController,
                maxLines: 2,
                prefixIcon: const Icon(Icons.note_outlined),
              ),

              const SizedBox(height: 32),

              // Place Order Button
              CustomButton(
                text: 'Place Order',
                onPressed: _placeOrder,
                isLoading: ordersState.isLoading,
                icon: Icons.check_circle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
