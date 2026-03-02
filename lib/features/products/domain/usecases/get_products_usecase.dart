import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';
import 'package:mini_store_app/features/products/domain/repositories/products_repository.dart';

class GetProductsUseCase {
  final ProductsRepository repository;

  GetProductsUseCase({required this.repository});

  Future<List<ProductEntity>> call() {
    return repository.getProducts();
  }
}
