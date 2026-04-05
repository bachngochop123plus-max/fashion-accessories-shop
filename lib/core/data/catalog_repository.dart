import '../models/product.dart';

class CatalogRepository {
  CatalogRepository._();

  static final CatalogRepository instance = CatalogRepository._();

  static final List<Product> _products = [
    const Product(
      id: '1',
      name: 'Vòng tay Bạc 925',
      description:
          'Vòng tay làm từ bạc 925 cao cấp, thiết kế tinh tế phù hợp mọi phong cách. '
          'Sản phẩm được đánh bóng kỹ lưỡng, bền màu và không gây dị ứng da.',
      price: 350000,
      discountPrice: 280000,
      imageUrl: 'https://picsum.photos/seed/bracelet1/400/400',
      images: [
        'https://picsum.photos/seed/bracelet1/400/400',
        'https://picsum.photos/seed/bracelet1a/400/400',
      ],
      category: 'Vòng tay',
      brand: 'SilverCraft',
      rating: 4.8,
      reviewCount: 124,
      stockQuantity: 50,
      isFeatured: true,
      isNew: false,
    ),
    const Product(
      id: '2',
      name: 'Dây chuyền Vàng 18K',
      description:
          'Dây chuyền vàng 18K sang trọng với mặt dây hình trái tim. '
          'Chiều dài 45cm, phù hợp làm quà tặng cho người thân yêu.',
      price: 1200000,
      discountPrice: 999000,
      imageUrl: 'https://picsum.photos/seed/necklace1/400/400',
      images: [
        'https://picsum.photos/seed/necklace1/400/400',
        'https://picsum.photos/seed/necklace1a/400/400',
      ],
      category: 'Dây chuyền',
      brand: 'GoldLux',
      rating: 4.9,
      reviewCount: 89,
      stockQuantity: 20,
      isFeatured: true,
      isNew: true,
    ),
    const Product(
      id: '3',
      name: 'Nhẫn Đính Đá CZ',
      description:
          'Nhẫn thời trang đính đá CZ lấp lánh, kiểu dáng hiện đại. '
          'Chất liệu hợp kim không gỉ, đa dạng size từ 5-10.',
      price: 180000,
      imageUrl: 'https://picsum.photos/seed/ring1/400/400',
      images: [
        'https://picsum.photos/seed/ring1/400/400',
        'https://picsum.photos/seed/ring1a/400/400',
      ],
      category: 'Nhẫn',
      brand: 'TrendJewel',
      rating: 4.5,
      reviewCount: 210,
      stockQuantity: 100,
      isFeatured: false,
      isNew: true,
    ),
    const Product(
      id: '4',
      name: 'Khuyên tai Ngọc Trai',
      description:
          'Khuyên tai ngọc trai tự nhiên, kích thước 8mm, màu trắng kem tự nhiên. '
          'Thiết kế cổ điển nhưng không kém phần sang trọng.',
      price: 450000,
      discountPrice: 380000,
      imageUrl: 'https://picsum.photos/seed/earring1/400/400',
      images: [
        'https://picsum.photos/seed/earring1/400/400',
        'https://picsum.photos/seed/earring1a/400/400',
      ],
      category: 'Khuyên tai',
      brand: 'PearlDream',
      rating: 4.7,
      reviewCount: 67,
      stockQuantity: 35,
      isFeatured: true,
      isNew: false,
    ),
    const Product(
      id: '5',
      name: 'Túi Xách Mini Da Thật',
      description:
          'Túi xách nhỏ gọn làm từ da bò thật, phù hợp đi tiệc hay dạo phố. '
          'Nhiều màu sắc đa dạng: đen, nâu, be, đỏ.',
      price: 890000,
      discountPrice: 720000,
      imageUrl: 'https://picsum.photos/seed/bag1/400/400',
      images: [
        'https://picsum.photos/seed/bag1/400/400',
        'https://picsum.photos/seed/bag1a/400/400',
      ],
      category: 'Túi xách',
      brand: 'LeatherCraft',
      rating: 4.6,
      reviewCount: 156,
      stockQuantity: 15,
      isFeatured: true,
      isNew: false,
    ),
    const Product(
      id: '6',
      name: 'Kính Mắt Gọng Tròn',
      description:
          'Kính mắt gọng tròn phong cách retro, tròng kính chống UV400. '
          'Gọng nhẹ, thoải mái khi đeo cả ngày.',
      price: 320000,
      imageUrl: 'https://picsum.photos/seed/glasses1/400/400',
      images: [
        'https://picsum.photos/seed/glasses1/400/400',
        'https://picsum.photos/seed/glasses1a/400/400',
      ],
      category: 'Kính mắt',
      brand: 'VisionStyle',
      rating: 4.4,
      reviewCount: 93,
      stockQuantity: 60,
      isFeatured: false,
      isNew: true,
    ),
    const Product(
      id: '7',
      name: 'Thắt lưng Da Nam',
      description:
          'Thắt lưng da bò thật dành cho nam, khóa mạ vàng cao cấp. '
          'Phù hợp với trang phục công sở và dự tiệc.',
      price: 550000,
      discountPrice: 450000,
      imageUrl: 'https://picsum.photos/seed/belt1/400/400',
      images: [
        'https://picsum.photos/seed/belt1/400/400',
        'https://picsum.photos/seed/belt1a/400/400',
      ],
      category: 'Thắt lưng',
      brand: 'LeatherCraft',
      rating: 4.3,
      reviewCount: 78,
      stockQuantity: 40,
      isFeatured: false,
      isNew: false,
    ),
    const Product(
      id: '8',
      name: 'Mũ Bucket Thêu Hoa',
      description:
          'Mũ bucket vải canvas thêu hoa thủ công, phong cách Hàn Quốc. '
          'Chống nắng hiệu quả, phù hợp đi biển hay dạo phố.',
      price: 220000,
      imageUrl: 'https://picsum.photos/seed/hat1/400/400',
      images: [
        'https://picsum.photos/seed/hat1/400/400',
        'https://picsum.photos/seed/hat1a/400/400',
      ],
      category: 'Mũ nón',
      brand: 'HanStyle',
      rating: 4.5,
      reviewCount: 201,
      stockQuantity: 80,
      isFeatured: false,
      isNew: true,
    ),
    const Product(
      id: '9',
      name: 'Khăn Lụa Cao Cấp',
      description:
          'Khăn quàng cổ làm từ lụa tơ tằm 100%, màu sắc phong phú. '
          'Mềm mịn, nhẹ nhàng, phù hợp mọi mùa.',
      price: 680000,
      discountPrice: 560000,
      imageUrl: 'https://picsum.photos/seed/scarf1/400/400',
      images: [
        'https://picsum.photos/seed/scarf1/400/400',
        'https://picsum.photos/seed/scarf1a/400/400',
      ],
      category: 'Khăn',
      brand: 'SilkLine',
      rating: 4.7,
      reviewCount: 44,
      stockQuantity: 25,
      isFeatured: true,
      isNew: false,
    ),
    const Product(
      id: '10',
      name: 'Cài tóc Pha Lê',
      description:
          'Cài tóc đính pha lê cao cấp, thiết kế bướm lấp lánh. '
          'Phù hợp dự tiệc, đám cưới và các sự kiện đặc biệt.',
      price: 150000,
      discountPrice: 120000,
      imageUrl: 'https://picsum.photos/seed/hairpin1/400/400',
      images: [
        'https://picsum.photos/seed/hairpin1/400/400',
        'https://picsum.photos/seed/hairpin1a/400/400',
      ],
      category: 'Phụ kiện tóc',
      brand: 'CrystalHair',
      rating: 4.6,
      reviewCount: 132,
      stockQuantity: 120,
      isFeatured: false,
      isNew: true,
    ),
    const Product(
      id: '11',
      name: 'Đồng hồ Nữ Rose Gold',
      description:
          'Đồng hồ nữ mặt số nhỏ, dây da mềm màu rose gold. '
          'Máy Nhật chính xác, kính sapphire chống xước.',
      price: 2500000,
      discountPrice: 1999000,
      imageUrl: 'https://picsum.photos/seed/watch1/400/400',
      images: [
        'https://picsum.photos/seed/watch1/400/400',
        'https://picsum.photos/seed/watch1a/400/400',
      ],
      category: 'Đồng hồ',
      brand: 'TimeElegant',
      rating: 4.9,
      reviewCount: 58,
      stockQuantity: 10,
      isFeatured: true,
      isNew: false,
    ),
    const Product(
      id: '12',
      name: 'Ví Da Nữ Nhỏ Gọn',
      description:
          'Ví cầm tay nhỏ gọn làm từ da PU cao cấp, nhiều ngăn tiện dụng. '
          'Kích thước 19x10cm, đựng vừa điện thoại và giấy tờ cơ bản.',
      price: 350000,
      imageUrl: 'https://picsum.photos/seed/wallet1/400/400',
      images: [
        'https://picsum.photos/seed/wallet1/400/400',
        'https://picsum.photos/seed/wallet1a/400/400',
      ],
      category: 'Ví',
      brand: 'FashionBag',
      rating: 4.4,
      reviewCount: 89,
      stockQuantity: 45,
      isFeatured: false,
      isNew: false,
    ),
  ];

  static const List<String> categories = [
    'Tất cả',
    'Vòng tay',
    'Dây chuyền',
    'Nhẫn',
    'Khuyên tai',
    'Túi xách',
    'Kính mắt',
    'Thắt lưng',
    'Mũ nón',
    'Khăn',
    'Phụ kiện tóc',
    'Đồng hồ',
    'Ví',
  ];

  List<Product> getAllProducts() => List.unmodifiable(_products);

  List<Product> getFeaturedProducts() =>
      _products.where((p) => p.isFeatured).toList();

  List<Product> getNewProducts() =>
      _products.where((p) => p.isNew).toList();

  List<Product> getProductsByCategory(String category) {
    if (category == 'Tất cả') return List.unmodifiable(_products);
    return _products.where((p) => p.category == category).toList();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return _products
        .where((p) =>
            p.name.toLowerCase().contains(lowerQuery) ||
            p.description.toLowerCase().contains(lowerQuery) ||
            p.category.toLowerCase().contains(lowerQuery) ||
            p.brand.toLowerCase().contains(lowerQuery))
        .toList();
  }

  List<Product> getSortedProducts({
    required List<Product> products,
    required String sortBy,
  }) {
    final sorted = List<Product>.from(products);
    switch (sortBy) {
      case 'price_asc':
        sorted.sort((a, b) => a.effectivePrice.compareTo(b.effectivePrice));
      case 'price_desc':
        sorted.sort((a, b) => b.effectivePrice.compareTo(a.effectivePrice));
      case 'rating':
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
      case 'newest':
        sorted.sort((a, b) => (b.isNew ? 1 : 0) - (a.isNew ? 1 : 0));
      default:
        break;
    }
    return sorted;
  }
}
