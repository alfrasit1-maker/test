import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';
import 'package:mini_store_app/features/products/domain/repositories/products_repository.dart';

class GetProductByIdUseCase {
  final ProductsRepository repository;

  GetProductByIdUseCase({required this.repository});

  Future<ProductEntity> call(String id) {
    return repository.getProductById(id);
  }
}
