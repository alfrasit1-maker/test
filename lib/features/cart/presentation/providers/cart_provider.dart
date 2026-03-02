import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_store_app/features/cart/domain/entities/cart_item_entity.dart';
import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';

/// Cart State Notifier
class CartNotifier extends StateNotifier<List<CartItemEntity>> {
  CartNotifier() : super([]);

  /// أضف منتج للسلة أو زيادة الكمية
  void addItem(ProductEntity product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      // إذا كان المنتج موجوداً، زد الكمية
      final updatedItem = state[existingIndex].copyWith(
        quantity: state[existingIndex].quantity + 1,
      );
      state = [...state];
      state[existingIndex] = updatedItem;
    } else {
      // أضف منتج جديد
      state = [...state, CartItemEntity(product: product, quantity: 1)];
    }
  }

  /// أزل منتج من السلة
  void removeItem(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  /// زيادة كمية المنتج
  void increaseQuantity(String productId) {
    final itemIndex = state.indexWhere((item) => item.product.id == productId);
    if (itemIndex >= 0) {
      final updatedItem = state[itemIndex].copyWith(
        quantity: state[itemIndex].quantity + 1,
      );
      state = [...state];
      state[itemIndex] = updatedItem;
    }
  }

  /// تقليل كمية المنتج
  void decreaseQuantity(String productId) {
    final itemIndex = state.indexWhere((item) => item.product.id == productId);
    if (itemIndex >= 0) {
      if (state[itemIndex].quantity > 1) {
        final updatedItem = state[itemIndex].copyWith(
          quantity: state[itemIndex].quantity - 1,
        );
        state = [...state];
        state[itemIndex] = updatedItem;
      } else {
        removeItem(productId);
      }
    }
  }

  /// مسح السلة كاملة
  void clearCart() {
    state = [];
  }
}

/// Cart Provider
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItemEntity>>((ref) {
  return CartNotifier();
});

/// Cart Total Items Count
final cartTotalCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.length;
});

/// Cart Total Items Quantity
final cartTotalQuantityProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});

/// Cart Total Price
final cartTotalPriceProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0.0, (sum, item) => sum + item.totalPrice);
});

/// Is Product In Cart
final isProductInCartProvider = Provider.family<bool, String>((ref, productId) {
  final cart = ref.watch(cartProvider);
  return cart.any((item) => item.product.id == productId);
});
