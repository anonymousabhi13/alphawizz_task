import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../controllers/order_controller.dart';
import '../../data/models/order_model.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  final OrderController _controller = Get.find<OrderController>();

  @override
  void initState() {
    super.initState();
    final orderId = Get.arguments as int;
    _controller.fetchOrderDetail(orderId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.orderDetails),
      ),
      body: Obx(() {
        if (_controller.isLoading.value && _controller.orderDetail.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final order = _controller.orderDetail.value;
        if (order == null) {
          return const Center(child: Text("Order details not found."));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Order ID Card
              _buildOrderHeaderCard(order),

              const SizedBox(height: 16),

              // 2. Visual Status Timeline
              _buildStatusTimeline(order),

              const SizedBox(height: 16),

              // 3. Shipping Address Card
              _buildShippingAddressCard(order),

              const SizedBox(height: 16),

              // 4. Products List Card
              _buildProductsListCard(order),

              const SizedBox(height: 16),

              // 5. Order Totals Card
              _buildOrderTotalsCard(order),

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildOrderHeaderCard(OrderModel order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Order Number", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                Text(order.orderNumber, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Payment Method", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                Text(order.paymentMethod, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Payment Status", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                Text(
                  order.paymentStatus,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: order.paymentStatus == 'PAID' ? AppColors.success : AppColors.warning,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTimeline(OrderModel order) {
    final statusList = ['PENDING', 'CONFIRMED', 'PROCESSING', 'SHIPPED', 'DELIVERED'];
    final currentStatusIndex = statusList.indexOf(order.orderStatus);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppStrings.statusTimeline,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(height: 24),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: statusList.length,
              itemBuilder: (context, index) {
                final status = statusList[index];
                final isCompleted = index <= currentStatusIndex && order.orderStatus != 'CANCELLED';
                final isActive = index == currentStatusIndex && order.orderStatus != 'CANCELLED';

                Color iconColor = isCompleted ? AppColors.success : AppColors.textMuted;
                if (isActive) iconColor = AppColors.primary;

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dot and line column
                    Column(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted ? iconColor.withOpacity(0.1) : Colors.transparent,
                            border: Border.all(
                              color: iconColor,
                              width: isActive ? 5 : 2,
                            ),
                          ),
                          child: isCompleted && !isActive
                              ? Icon(Icons.check, size: 10, color: iconColor)
                              : null,
                        ),
                        if (index < statusList.length - 1)
                          Container(
                            width: 2,
                            height: 36,
                            color: index < currentStatusIndex && order.orderStatus != 'CANCELLED'
                                ? AppColors.success
                                : AppColors.border,
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    // Status text column
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              status,
                              style: TextStyle(
                                fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
                                color: isActive ? AppColors.primary : (isCompleted ? AppColors.textPrimary : AppColors.textMuted),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isActive ? "Current status of your order" : (isCompleted ? "Completed step" : "Pending step"),
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            if (order.orderStatus == 'CANCELLED') ...[
              const Divider(height: 32),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.cancel, color: AppColors.error),
                    SizedBox(width: 12),
                    Text(
                      "This order has been CANCELLED",
                      style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildShippingAddressCard(OrderModel order) {
    final addr = order.shippingAddress;
    if (addr == null) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Shipping Address",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(height: 24),
            Text(addr.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("${addr.addressLine1}, ${addr.addressLine2 ?? ''}"),
            Text("${addr.city}, ${addr.state}, ${addr.country} - ${addr.postalCode}"),
            const SizedBox(height: 4),
            Text("Mobile: ${addr.mobile}", style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsListCard(OrderModel order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Order Items (${order.items.length})",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Divider(height: 24),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: order.items.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final item = order.items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: item.thumbnail != null && item.thumbnail!.isNotEmpty
                            ? Image.network(item.thumbnail!, fit: BoxFit.cover)
                            : const Icon(Icons.image),
                      ),
                      const SizedBox(width: 12),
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
                      const SizedBox(width: 8),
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

  Widget _buildOrderTotalsCard(OrderModel order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Subtotal", style: TextStyle(color: AppColors.textSecondary)),
                Text("\$${order.subtotal.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tax (18%)", style: TextStyle(color: AppColors.textSecondary)),
                Text("\$${order.taxAmount.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.textPrimary)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Shipping Fee", style: TextStyle(color: AppColors.textSecondary)),
                Text("\$${order.shippingAmount.toStringAsFixed(2)}", style: const TextStyle(color: AppColors.textPrimary)),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Amount Paid", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(
                  "\$${order.totalAmount.toStringAsFixed(2)}",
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
