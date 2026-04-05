import 'package:flutter_test/flutter_test.dart';
import 'package:detai_shopbanphukienthoitrang/core/models/product.dart';
import 'package:detai_shopbanphukienthoitrang/core/data/catalog_repository.dart';
import 'package:detai_shopbanphukienthoitrang/core/errors/failure.dart';

void main() {
  group('Product model', () {
    const product = Product(
      id: '1',
      name: 'Test Product',
      description: 'Description',
      price: 100000,
      discountPrice: 80000,
      imageUrl: 'https://example.com/image.jpg',
      category: 'Test',
    );

    test('hasDiscount returns true when discountPrice < price', () {
      expect(product.hasDiscount, isTrue);
    });

    test('effectivePrice returns discountPrice when discount exists', () {
      expect(product.effectivePrice, equals(80000));
    });

    test('discountPercent calculates correctly', () {
      expect(product.discountPercent, equals(20));
    });

    test('inStock returns false when stockQuantity is 0', () {
      expect(product.inStock, isFalse);
    });

    test('copyWith creates updated copy', () {
      final updated = product.copyWith(name: 'Updated');
      expect(updated.name, 'Updated');
      expect(updated.id, product.id);
    });

    test('toJson / fromJson round-trip', () {
      final json = product.toJson();
      final restored = Product.fromJson(json);
      expect(restored, equals(product));
    });
  });

  group('CatalogRepository', () {
    final catalog = CatalogRepository.instance;

    test('getAllProducts returns non-empty list', () {
      expect(catalog.getAllProducts(), isNotEmpty);
    });

    test('getFeaturedProducts returns only featured items', () {
      final featured = catalog.getFeaturedProducts();
      expect(featured.every((p) => p.isFeatured), isTrue);
    });

    test('getNewProducts returns only new items', () {
      final newProducts = catalog.getNewProducts();
      expect(newProducts.every((p) => p.isNew), isTrue);
    });

    test('getProductById returns correct product', () {
      final product = catalog.getProductById('1');
      expect(product, isNotNull);
      expect(product!.id, equals('1'));
    });

    test('getProductById returns null for unknown id', () {
      expect(catalog.getProductById('unknown_id'), isNull);
    });

    test('searchProducts finds matching products', () {
      final results = catalog.searchProducts('vòng');
      expect(results, isNotEmpty);
    });

    test('getProductsByCategory returns correct category', () {
      const category = 'Nhẫn';
      final products = catalog.getProductsByCategory(category);
      expect(products.every((p) => p.category == category), isTrue);
    });

    test('getProductsByCategory with "Tất cả" returns all products', () {
      final all = catalog.getProductsByCategory('Tất cả');
      expect(all.length, equals(catalog.getAllProducts().length));
    });

    test('getSortedProducts by price_asc sorts correctly', () {
      final all = catalog.getAllProducts();
      final sorted = catalog.getSortedProducts(
        products: List.from(all),
        sortBy: 'price_asc',
      );
      for (int i = 0; i < sorted.length - 1; i++) {
        expect(
          sorted[i].effectivePrice,
          lessThanOrEqualTo(sorted[i + 1].effectivePrice),
        );
      }
    });
  });

  group('Failure classes', () {
    test('ServerFailure holds message and statusCode', () {
      const failure = ServerFailure(message: 'Server error', statusCode: 500);
      expect(failure.message, 'Server error');
      expect(failure.statusCode, 500);
    });

    test('NetworkFailure has default message', () {
      const failure = NetworkFailure();
      expect(failure.message, isNotEmpty);
    });

    test('AuthFailure extends Failure', () {
      const failure = AuthFailure();
      expect(failure, isA<Failure>());
    });
  });
}
