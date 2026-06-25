import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../controllers/product_detail_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../data/models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductDetailController _controller = Get.find<ProductDetailController>();
  final PageController _pageController = PageController();
  int _activeImageIndex = 0;
  
  // Interactive mock selections to look exactly like mockup
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 3; // defaults to size '7'

  bool _isFavorite = true;
  bool _isDescriptionExpanded = false;

  final List<String> _sizes = ['4', '5', '6', '7', '8'];

  @override
  void initState() {
    super.initState();
    final productId = Get.arguments as int;
    _controller.fetchProductDetail(productId);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final product = _controller.product.value;
        if (product == null) {
          return const Center(child: Text("Product not found."));
        }

        final rating = 4.8; // Mock rating from screen

        return Column(
          children: [
            // Scrollable detail contents
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Image Carousel with custom mint background
                    _buildImageHeroArea(product, rating),

                    // 2. Info Details
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name & Favorite row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isFavorite = !_isFavorite;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFEF4444), // Solid red circle
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Price
                          Obx(() {
                            final price = _controller.currentPrice.value;
                            final salePrice = _controller.currentSalePrice.value;
                            final displayPrice = salePrice ?? price;
                            return Text(
                              "₹${displayPrice.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F172A),
                              ),
                            );
                          }),
                          const SizedBox(height: 20),

                          // Color selector
                          Text(
                            _controller.selectedVariant.value != null
                                ? "${_controller.selectedVariant.value!.variantName.toUpperCase()}: ${_controller.selectedVariant.value!.variantValue.toUpperCase()}"
                                : "VARIANT DETAILS",
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF475569),
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildColorOptions(product),
                          const SizedBox(height: 24),

                          // Size selector
                          const Text(
                            "SELECT SIZE (UK SIZE)",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF475569),
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildSizeOptions(),
                          const SizedBox(height: 24),

                          // Description
                          const Text(
                            "Description",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            product.description ??
                                "Nike is one of the world's leading sportswear brands, known for its innovation, quality, and iconic designs. From high-performance footwear to everyday essentials, Nike products are crafted to enhance comfort, support movement, and elevate.",
                            maxLines: _isDescriptionExpanded ? null : 3,
                            overflow: _isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isDescriptionExpanded = !_isDescriptionExpanded;
                              });
                            },
                            child: Text(
                              _isDescriptionExpanded ? "Read Less" : "Read More",
                              style: const TextStyle(
                                color: Color(0xFFF97316),
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Buy & Quantity panel
            _buildBottomActionBar(),
          ],
        );
      }),
    );
  }

  Widget _buildImageHeroArea(ProductModel product, double rating) {
    final imagesList = _controller.images;
    final hasImages = imagesList.isNotEmpty;

    return Container(
      width: double.infinity,
      height: 340,
      decoration: const BoxDecoration(
        color: Color(0xFFE2F3EC), // Mint Green Pastel Background
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Stack(
        children: [
          // Carousel view
          PageView.builder(
            controller: _pageController,
            itemCount: hasImages ? imagesList.length : 1,
            onPageChanged: (idx) {
              setState(() {
                _activeImageIndex = idx;
              });
            },
            itemBuilder: (context, index) {
              final imgUrl = hasImages ? imagesList[index].imageUrl : product.thumbnail;
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  child: imgUrl != null && imgUrl.isNotEmpty
                      ? Image.network(imgUrl, fit: BoxFit.contain)
                      : const Icon(Icons.image_outlined, size: 80, color: AppColors.textMuted),
                ),
              );
            },
          ),

          // Custom Header Navigation
          Positioned(
            top: MediaQuery.of(context).padding.top,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF0F172A), size: 20),
                  onPressed: () => Get.back(),
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF0F172A), size: 22),
                  onPressed: () => Get.toNamed('/cart'),
                ),
              ],
            ),
          ),

          // Rating Badge (Yellow badge in bottom right)
          Positioned(
            bottom: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFB300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.white, size: 10),
                  const SizedBox(width: 4),
                  Text(
                    rating.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Page indicators
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                hasImages ? imagesList.length : 4,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _activeImageIndex == index ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _activeImageIndex == index
                        ? const Color(0xFFF97316)
                        : const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorOptions(ProductModel product) {
    final List<String> colorThumbnails = [];
    if (_controller.images.isNotEmpty) {
      colorThumbnails.addAll(_controller.images.map((img) => img.imageUrl));
    } else if (product.thumbnail != null) {
      colorThumbnails.add(product.thumbnail!);
    }

    return SizedBox(
      height: 72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: colorThumbnails.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedColorIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedColorIndex = index;
                _activeImageIndex = index;
              });
              if (_pageController.hasClients) {
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            },
            child: Stack(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: isSelected ? const Color(0xFFF97316) : Colors.grey[200]!,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: colorThumbnails[index].isNotEmpty
                          ? Image.network(colorThumbnails[index], fit: BoxFit.contain)
                          : const Icon(Icons.image),
                    ),
                  ),
                ),
                if (isSelected)
                  const Positioned(
                    bottom: 4,
                    right: 16,
                    child: Icon(
                      Icons.check_circle,
                      color: Color(0xFFF97316),
                      size: 16,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSizeOptions() {
    return Row(
      children: List.generate(_sizes.length, (index) {
        final isSelected = _selectedSizeIndex == index;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedSizeIndex = index;
            });
          },
          child: Stack(
            children: [
              Container(
                width: 48,
                height: 48,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: isSelected ? const Color(0xFFF97316) : Colors.grey[200]!,
                    width: isSelected ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    _sizes[index],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? const Color(0xFFF97316) : const Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),
              if (isSelected)
                const Positioned(
                  bottom: 2,
                  right: 14,
                  child: Icon(
                    Icons.check_circle,
                    color: Color(0xFFF97316),
                    size: 10,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildBottomActionBar() {
    final cartController = Get.find<CartController>();
    final productId = _controller.product.value!.id;

    return Obx(() {
      final variantId = _controller.selectedVariant.value?.id ?? 0;
      final inCartItem = cartController.cart.value?.items.firstWhereOrNull(
        (item) => item.productId == productId && (variantId == 0 || item.variantId == variantId),
      );

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[100]!)),
        ),
        child: inCartItem != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "In Cart",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  Container(
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFF97316), width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {
                            final newQty = inCartItem.quantity - 1;
                            cartController.updateItemQuantity(inCartItem.id, newQty);
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              "—",
                              style: TextStyle(
                                color: Color(0xFFF97316),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          "${inCartItem.quantity}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF97316),
                          ),
                        ),
                        const SizedBox(width: 16),
                        GestureDetector(
                          onTap: () {
                            final newQty = inCartItem.quantity + 1;
                            cartController.updateItemQuantity(inCartItem.id, newQty);
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              "+",
                              style: TextStyle(
                                color: Color(0xFFF97316),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : SizedBox(
                width: double.infinity,
                height: 52,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFBBF24), Color(0xFFF97316)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      cartController.addItemToCart(
                        productId: productId,
                        variantId: variantId,
                        quantity: 1,
                      );
                    },
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
      );
    });
  }
}
