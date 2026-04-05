import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/data/catalog_repository.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/models/product.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/base_screen.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/search_bar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CatalogRepository _catalog = sl<CatalogRepository>();

  String _selectedCategory = 'Tất cả';
  String _searchQuery = '';
  String _sortBy = 'default';

  List<Product> get _filteredProducts {
    var products = _catalog.getProductsByCategory(_selectedCategory);
    if (_searchQuery.isNotEmpty) {
      products = _catalog.searchProducts(_searchQuery);
    }
    return _catalog.getSortedProducts(products: products, sortBy: _sortBy);
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      showAppBar: false,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SearchBarWidget(
                    onChanged: (q) => setState(() => _searchQuery = q),
                  ),
                ),
                const SizedBox(height: 12),
                _buildCategoryList(),
                const SizedBox(height: 8),
                if (_catalog.getFeaturedProducts().isNotEmpty &&
                    _selectedCategory == 'Tất cả' &&
                    _searchQuery.isEmpty)
                  _buildFeaturedSection(),
              ],
            ),
          ),
          _buildProductGrid(),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      floating: true,
      pinned: false,
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fashion Shop 👜',
            style: AppTextStyles.headlineMedium,
          ),
          Text(
            'Khám phá phụ kiện thời trang',
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.tune_rounded),
          onPressed: _showSortSheet,
        ),
      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: CatalogRepository.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final cat = CatalogRepository.categories[i];
          return CategoryChip(
            label: cat,
            isSelected: _selectedCategory == cat,
            onTap: () => setState(() {
              _selectedCategory = cat;
              _searchQuery = '';
            }),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedSection() {
    final featured = _catalog.getFeaturedProducts();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('⭐ Nổi bật', style: AppTextStyles.headlineSmall),
              TextButton(
                onPressed: () {},
                child: const Text('Xem tất cả'),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: featured.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => ProductCard(
              product: featured[i],
              width: 160,
              onTap: () => context.push(
                AppRouter.productDetailPath(featured[i].id),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;

    if (products.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off_rounded,
                  size: 64, color: AppColors.textHint),
              const SizedBox(height: 12),
              Text(
                'Không tìm thấy sản phẩm',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.72,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => ProductCard(
            product: products[index],
            onTap: () => context.push(
              AppRouter.productDetailPath(products[index].id),
            ),
          ),
          childCount: products.length,
        ),
      ),
    );
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SortSheet(
        selected: _sortBy,
        onSelect: (v) {
          setState(() => _sortBy = v);
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _SortSheet extends StatelessWidget {
  const _SortSheet({required this.selected, required this.onSelect});

  final String selected;
  final void Function(String) onSelect;

  static const options = [
    ('default', 'Mặc định'),
    ('price_asc', 'Giá: Thấp đến cao'),
    ('price_desc', 'Giá: Cao đến thấp'),
    ('rating', 'Đánh giá cao nhất'),
    ('newest', 'Mới nhất'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Text('Sắp xếp theo', style: AppTextStyles.headlineSmall),
            ),
            ...options.map(
              (opt) => ListTile(
                title: Text(opt.$2, style: AppTextStyles.bodyMedium),
                trailing: selected == opt.$1
                    ? const Icon(Icons.check, color: AppColors.accent)
                    : null,
                onTap: () => onSelect(opt.$1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
