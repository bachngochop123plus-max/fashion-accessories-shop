import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/data/catalog_repository.dart';
import '../../../../core/data/database_helper.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/models/product.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.productId});

  final String productId;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late final Product? _product;
  bool _isFavorite = false;
  int _selectedImageIndex = 0;

  static final _currencyFormatter = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    _product = sl<CatalogRepository>().getProductById(widget.productId);
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    if (_product == null) return;
    final fav = await sl<DatabaseHelper>().isFavorite(_product!.id);
    if (mounted) setState(() => _isFavorite = fav);
  }

  Future<void> _toggleFavorite() async {
    if (_product == null) return;
    final db = sl<DatabaseHelper>();
    if (_isFavorite) {
      await db.deleteFavorite(_product!.id);
    } else {
      await db.insertFavorite({
        'product_id': _product!.id,
        'name': _product!.name,
        'image_url': _product!.imageUrl,
        'price': _product!.price,
        'discount_price': _product!.discountPrice,
        'category': _product!.category,
        'rating': _product!.rating,
        'added_at': DateTime.now().toIso8601String(),
      });
    }
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    if (_product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Không tìm thấy')),
        body: const Center(child: Text('Sản phẩm không tồn tại')),
      );
    }

    final product = _product!;
    final images = product.images.isNotEmpty ? product.images : [product.imageUrl];

    return BlocProvider(
      create: (_) => sl<CartCubit>(),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: AppColors.background,
          body: CustomScrollView(
            slivers: [
              _buildSliverAppBar(product, images),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBadges(product),
                      const SizedBox(height: 8),
                      Text(product.name, style: AppTextStyles.headlineLarge),
                      const SizedBox(height: 8),
                      _buildRating(product),
                      const SizedBox(height: 16),
                      _buildPrice(product),
                      const SizedBox(height: 20),
                      _buildDivider(),
                      const SizedBox(height: 16),
                      Text('Mô tả sản phẩm', style: AppTextStyles.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        product.description,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildProductInfo(product),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: _buildBottomBar(context, product),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(Product product, List<String> images) {
    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: AppColors.cardShadow, blurRadius: 8),
            ],
          ),
          child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(color: AppColors.cardShadow, blurRadius: 8),
              ],
            ),
            child: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? AppColors.favorite : AppColors.textSecondary,
              size: 20,
            ),
          ),
          onPressed: _toggleFavorite,
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              onPageChanged: (i) =>
                  setState(() => _selectedImageIndex = i),
              itemCount: images.length,
              itemBuilder: (_, i) => Image.network(
                images[i],
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 64),
              ),
            ),
            if (images.length > 1)
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    images.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _selectedImageIndex ? 16 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == _selectedImageIndex
                            ? AppColors.primary
                            : AppColors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadges(Product product) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            product.category,
            style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
          ),
        ),
        if (product.brand.isNotEmpty) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              product.brand,
              style: AppTextStyles.labelMedium.copyWith(color: AppColors.accent),
            ),
          ),
        ],
        if (product.isNew) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Mới',
              style: AppTextStyles.labelMedium.copyWith(color: AppColors.success),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRating(Product product) {
    return Row(
      children: [
        ...List.generate(
          5,
          (i) => Icon(
            i < product.rating.floor() ? Icons.star_rounded : Icons.star_outline_rounded,
            color: Colors.amber,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${product.rating} (${product.reviewCount} đánh giá)',
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(width: 16),
        Icon(
          Icons.inventory_2_outlined,
          size: 16,
          color: product.inStock ? AppColors.success : AppColors.error,
        ),
        const SizedBox(width: 4),
        Text(
          product.inStock ? 'Còn ${product.stockQuantity} sản phẩm' : 'Hết hàng',
          style: AppTextStyles.bodySmall.copyWith(
            color: product.inStock ? AppColors.success : AppColors.error,
          ),
        ),
      ],
    );
  }

  Widget _buildPrice(Product product) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          _currencyFormatter.format(product.effectivePrice),
          style: AppTextStyles.price,
        ),
        if (product.hasDiscount) ...[
          const SizedBox(width: 12),
          Text(
            _currencyFormatter.format(product.price),
            style: AppTextStyles.priceStrikethrough,
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.badge,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '-${product.discountPercent}%',
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDivider() {
    return const Divider(color: AppColors.divider, height: 1);
  }

  Widget _buildProductInfo(Product product) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _infoRow('Thương hiệu', product.brand.isNotEmpty ? product.brand : 'N/A'),
          _infoRow('Danh mục', product.category),
          _infoRow('Tình trạng',
              product.inStock ? 'Còn hàng' : 'Hết hàng'),
          _infoRow('Đánh giá', '${product.rating}/5.0'),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textSecondary)),
          Text(value,
              style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, Product product) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _toggleFavorite,
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? AppColors.favorite : AppColors.primary,
              ),
              label: Text(_isFavorite ? 'Đã yêu thích' : 'Yêu thích'),
              style: OutlinedButton.styleFrom(
                foregroundColor:
                    _isFavorite ? AppColors.favorite : AppColors.primary,
                side: BorderSide(
                  color: _isFavorite ? AppColors.favorite : AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: product.inStock
                  ? () {
                      context.read<CartCubit>().addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Đã thêm vào giỏ hàng!'),
                          backgroundColor: AppColors.success,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.shopping_cart_outlined),
              label: const Text('Thêm vào giỏ'),
            ),
          ),
        ],
      ),
    );
  }
}
