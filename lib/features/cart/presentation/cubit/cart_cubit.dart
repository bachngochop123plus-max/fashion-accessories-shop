import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/data/database_helper.dart';
import '../../../../core/models/product.dart';

part 'cart_state.dart';

class CartItem extends Equatable {
  final int id;
  final Product product;
  final int quantity;

  const CartItem({
    required this.id,
    required this.product,
    required this.quantity,
  });

  double get subtotal => product.effectivePrice * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, product, quantity];
}

class CartCubit extends Cubit<CartState> {
  CartCubit({required this.databaseHelper}) : super(CartInitial()) {
    loadCart();
  }

  final DatabaseHelper databaseHelper;

  Future<void> loadCart() async {
    emit(CartLoading());
    try {
      final rows = await databaseHelper.getCartItems();
      final items = rows.map(_rowToCartItem).toList();
      emit(CartLoaded(items: items));
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> addToCart(Product product) async {
    try {
      await databaseHelper.insertCartItem({
        'product_id': product.id,
        'name': product.name,
        'image_url': product.imageUrl,
        'price': product.price,
        'discount_price': product.discountPrice,
        'quantity': 1,
        'created_at': DateTime.now().toIso8601String(),
      });
      await loadCart();
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> increaseQuantity(CartItem item) async {
    try {
      await databaseHelper.updateCartItemQuantity(
        item.id,
        item.quantity + 1,
      );
      await loadCart();
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> decreaseQuantity(CartItem item) async {
    if (item.quantity <= 1) {
      await removeFromCart(item);
      return;
    }
    try {
      await databaseHelper.updateCartItemQuantity(
        item.id,
        item.quantity - 1,
      );
      await loadCart();
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> removeFromCart(CartItem item) async {
    try {
      await databaseHelper.deleteCartItem(item.id);
      await loadCart();
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> clearCart() async {
    try {
      await databaseHelper.clearCart();
      emit(const CartLoaded(items: []));
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  CartItem _rowToCartItem(Map<String, dynamic> row) {
    return CartItem(
      id: row['id'] as int,
      product: Product(
        id: row['product_id'] as String,
        name: row['name'] as String,
        description: '',
        price: row['price'] as double,
        discountPrice: row['discount_price'] as double?,
        imageUrl: row['image_url'] as String,
        category: '',
      ),
      quantity: row['quantity'] as int,
    );
  }
}
