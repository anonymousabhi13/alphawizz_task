import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../controllers/checkout_controller.dart';
import '../../controllers/address_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../data/models/address_model.dart';
import '../../data/models/cart_model.dart';
import '../widgets/custom_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CheckoutController _checkoutController = Get.find<CheckoutController>();
  final AddressController _addressController = Get.find<AddressController>();
  final CartController _cartController = Get.find<CartController>();

  @override
  void initState() {
    super.initState();
    // Default select the default address from AddressController if available
    _addressController.fetchAddresses().then((_) {
      final defaultAddr = _addressController.addresses.firstWhereOrNull((a) => a.isDefault);
      if (defaultAddr != null) {
        _checkoutController.selectAddress(defaultAddr);
      } else if (_addressController.addresses.isNotEmpty) {
        _checkoutController.selectAddress(_addressController.addresses.first);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = _cartController.cart.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: Obx(() {
        if (_checkoutController.isLoading.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text("Processing Order... Please wait.", style: TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          );
        }

        if (cart == null || cart.items.isEmpty) {
          return const Center(child: Text("Cart is empty. Cannot checkout."));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Shipping Address Selection Card
              _buildAddressSection(),

              const SizedBox(height: 24),

              // 2. Payment Method Selector
              _buildPaymentMethodSection(),

              const SizedBox(height: 24),

              // 3. Order Items Summary Checklist
              _buildOrderSummaryItems(cart),

              const SizedBox(height: 24),

              // 4. Invoice Breakdown Card
              _buildInvoiceBreakdown(cart),

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        if (_checkoutController.isLoading.value || cart == null || cart.items.isEmpty) {
          return const SizedBox.shrink();
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              text: "PLACE ORDER (\$${cart.totals.totalAmount.toStringAsFixed(2)})",
              onPressed: () => _checkoutController.placeOrder(),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildAddressSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Shipping Address",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                TextButton(
                  onPressed: () => Get.toNamed('/addresses')?.then((_) {
                    // Refresh in case user added/updated address
                    _addressController.fetchAddresses().then((_) {
                      // Keep current selection if still valid, or re-select
                      if (_checkoutController.selectedAddress.value == null &&
                          _addressController.addresses.isNotEmpty) {
                        _checkoutController.selectAddress(_addressController.addresses.first);
                      }
                    });
                  }),
                  child: const Text("Manage"),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            Obx(() {
              final selected = _checkoutController.selectedAddress.value;
              if (selected == null) {
                return Center(
                  child: Column(
                    children: [
                      const Icon(Icons.location_off_outlined, color: AppColors.error, size: 32),
                      const SizedBox(height: 8),
                      const Text(
                        "No shipping address selected",
                        style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () => Get.toNamed('/addresses'),
                        child: const Text("Select/Add Address"),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(selected.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 6),
                  Text("${selected.addressLine1}, ${selected.addressLine2 ?? ''}"),
                  Text("${selected.city}, ${selected.state}, ${selected.country} - ${selected.postalCode}"),
                  const SizedBox(height: 4),
                  Text("Mobile: ${selected.mobile}", style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  const SizedBox(height: 12),
                  // Dropdown to quick switch address
                  DropdownButtonFormField<AddressModel>(
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      labelText: "Quick Switch Address",
                    ),
                    value: _addressController.addresses.firstWhereOrNull((a) => a.id == selected.id),
                    items: _addressController.addresses.map((addr) {
                      return DropdownMenuItem<AddressModel>(
                        value: addr,
                        child: Text(
                          "${addr.name} - ${addr.city}",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        _checkoutController.selectAddress(val);
                      }
                    },
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Payment Method",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(),
            Obx(() => RadioListTile<String>(
                  title: const Text("Cash on Delivery (COD)"),
                  subtitle: const Text("Pay with cash upon package receipt"),
                  value: "COD",
                  groupValue: _checkoutController.paymentMethod.value,
                  onChanged: (v) => _checkoutController.setPaymentMethod(v!),
                  activeColor: AppColors.primary,
                )),
            Obx(() => RadioListTile<String>(
                  title: const Text("Online Payment (Card)"),
                  subtitle: const Text("Pay using Visa/Mastercard credit/debit card"),
                  value: "CARD",
                  groupValue: _checkoutController.paymentMethod.value,
                  onChanged: (v) => _checkoutController.setPaymentMethod(v!),
                  activeColor: AppColors.primary,
                )),
            Obx(() => RadioListTile<String>(
                  title: const Text("UPI"),
                  subtitle: const Text("Pay instantly via GPay / PhonePe / Paytm"),
                  value: "UPI",
                  groupValue: _checkoutController.paymentMethod.value,
                  onChanged: (v) => _checkoutController.setPaymentMethod(v!),
                  activeColor: AppColors.primary,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummaryItems(CartModel cart) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Items List (${cart.items.length})",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cart.items.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.productName,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${item.variantName}: ${item.variantValue}  x${item.quantity}",
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "\$${item.subtotal.toStringAsFixed(2)}",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceBreakdown(CartModel cart) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Invoice Details",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Subtotal", style: TextStyle(color: AppColors.textSecondary)),
                Text("\$${cart.totals.subtotal.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tax (18% GST)", style: TextStyle(color: AppColors.textSecondary)),
                Text("\$${cart.totals.taxAmount.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Shipping Fee", style: TextStyle(color: AppColors.textSecondary)),
                Text(
                  cart.totals.shippingAmount == 0.00 ? "FREE" : "\$${cart.totals.shippingAmount.toStringAsFixed(2)}",
                  style: TextStyle(
                    color: cart.totals.shippingAmount == 0.00 ? AppColors.success : AppColors.textPrimary,
                    fontWeight: cart.totals.shippingAmount == 0.00 ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Amount", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(
                  "\$${cart.totals.totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
