import 'package:mini_store_app/core/error/failures.dart';
import 'package:mini_store_app/features/products/data/datasources/remote_products_data_source.dart';
import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';
import 'package:mini_store_app/features/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final RemoteProductsDataSource remoteDataSource;

  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      return await remoteDataSource.fetchProducts();
    } on Failure {
      rethrow;
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  @override
  Future<ProductEntity> getProductById(String id) async {
    try {
      return await remoteDataSource.getProductById(id);
    } on Failure {
      rethrow;
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }
}
