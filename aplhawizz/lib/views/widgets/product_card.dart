import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/product_model.dart';
import '../../controllers/cart_controller.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    // Alternating defaults to match the screenshot
    _isFavorite = widget.product.id % 3 == 1;
  }

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    
    // Mock rating based on product ID to look exactly like the screenshot
    double rating = 4.4;
    if (widget.product.id % 3 == 1) rating = 4.8;
    if (widget.product.id % 3 == 2) rating = 4.6;
    if (widget.product.id % 3 == 0) rating = 4.9;

    final price = widget.product.salePrice ?? widget.product.price;

    return GestureDetector(
      onTap: () => Get.toNamed('/product-detail', arguments: widget.product.id),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Image Container (with custom mint/light greenish pastel background)
            AspectRatio(
              aspectRatio: 1.1,
              child: Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2F3EC), // Mint Green Pastel Background
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    // Product Image
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        child: widget.product.thumbnail != null && widget.product.thumbnail!.isNotEmpty
                            ? Image.network(
                                widget.product.thumbnail!,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image_outlined, size: 40, color: AppColors.textMuted),
                              )
                            : const Icon(Icons.image_outlined, size: 40, color: AppColors.textMuted),
                      ),
                    ),

                    // Favorite Button (Heart icon)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),
                          child: Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: _isFavorite ? Colors.red : Colors.grey[400],
                            size: 16,
                          ),
                        ),
                      ),
                    ),

                    // Rating Badge (Yellow pill)
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFB300), // Yellow gold
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.white, size: 10),
                            const SizedBox(width: 2),
                            Text(
                              rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. Info details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    widget.product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),

                  // Brand name (grey, uppercase)
                  Text(
                    (widget.product.brand ?? 'BRAND').toUpperCase(),
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Price & Add button row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price (Rupees)
                      Expanded(
                        child: Text(
                          "₹${price.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Add Button / Added state indicator
                      Obx(() {
                        final inCartItem = cartController.cart.value?.items.firstWhereOrNull(
                          (item) => item.productId == widget.product.id,
                        );

                        if (inCartItem != null) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2F3EC), // Mint light green indicating added
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFF0F9D58), width: 1),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.check, color: Color(0xFF0F9D58), size: 12),
                                SizedBox(width: 4),
                                Text(
                                  "Added",
                                  style: TextStyle(
                                    color: Color(0xFF0F9D58),
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return GestureDetector(
                          onTap: () {
                            if (widget.product.hasVariants) {
                              Get.toNamed('/product-detail', arguments: widget.product.id);
                            } else {
                              cartController.addItemToCart(
                                productId: widget.product.id,
                                variantId: 0,
                                quantity: 1,
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF97316), // Premium Orange
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text(
                              "Add",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
