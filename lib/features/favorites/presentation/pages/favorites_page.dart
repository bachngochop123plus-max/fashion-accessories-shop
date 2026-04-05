import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/data/database_helper.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/base_screen.dart';

class _FavoriteItem {
  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final double? discountPrice;
  final String category;
  final double rating;

  const _FavoriteItem({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.discountPrice,
    required this.category,
    required this.rating,
  });

  double get effectivePrice => discountPrice ?? price;

  factory _FavoriteItem.fromMap(Map<String, dynamic> map) {
    return _FavoriteItem(
      productId: map['product_id'] as String,
      name: map['name'] as String,
      imageUrl: map['image_url'] as String,
      price: (map['price'] as num).toDouble(),
      discountPrice: map['discount_price'] != null
          ? (map['discount_price'] as num).toDouble()
          : null,
      category: map['category'] as String,
      rating: (map['rating'] as num).toDouble(),
    );
  }
}

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<_FavoriteItem> _favorites = [];
  bool _loading = true;

  static final _currencyFormatter = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _loading = true);
    final rows = await sl<DatabaseHelper>().getFavorites();
    setState(() {
      _favorites = rows.map(_FavoriteItem.fromMap).toList();
      _loading = false;
    });
  }

  Future<void> _removeFavorite(String productId) async {
    await sl<DatabaseHelper>().deleteFavorite(productId);
    await _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: 'Yêu thích ❤️',
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
              ? _buildEmpty()
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: _favorites.length,
                  itemBuilder: (_, i) =>
                      _FavoriteCard(
                    item: _favorites[i],
                    currencyFormatter: _currencyFormatter,
                    onRemove: () => _removeFavorite(_favorites[i].productId),
                    onTap: () => context.push(
                      AppRouter.productDetailPath(_favorites[i].productId),
                    ),
                  ),
                ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.border,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border_rounded,
              size: 64,
              color: AppColors.textHint,
            ),
          ),
          const SizedBox(height: 20),
          Text('Chưa có sản phẩm yêu thích', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 8),
          Text(
            'Nhấn ❤️ trên sản phẩm để lưu vào đây',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  const _FavoriteCard({
    required this.item,
    required this.currencyFormatter,
    required this.onRemove,
    required this.onTap,
  });

  final _FavoriteItem item;
  final NumberFormat currencyFormatter;
  final VoidCallback onRemove;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: AppColors.cardShadow, blurRadius: 8),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.border,
                        child: const Icon(Icons.image_not_supported_outlined,
                            color: AppColors.textHint),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: AppColors.favorite,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: AppTextStyles.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 14, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(item.rating.toStringAsFixed(1),
                          style: AppTextStyles.labelSmall),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currencyFormatter.format(item.effectivePrice),
                    style: AppTextStyles.priceSmall,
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
