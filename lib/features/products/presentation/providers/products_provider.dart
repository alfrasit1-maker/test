import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_store_app/features/products/data/datasources/remote_products_data_source.dart';
import 'package:mini_store_app/features/products/data/repositories/products_repository_impl.dart';
import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';
import 'package:mini_store_app/features/products/domain/repositories/products_repository.dart';
import 'package:mini_store_app/features/products/domain/usecases/get_product_by_id_usecase.dart';
import 'package:mini_store_app/features/products/domain/usecases/get_products_usecase.dart';

/// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
});

/// Remote Data Source Provider
final remoteProductsDataSourceProvider = Provider<RemoteProductsDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return RemoteProductsDataSourceImpl(dio: dio);
});

/// Repository Provider
final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  final remoteDataSource = ref.watch(remoteProductsDataSourceProvider);
  return ProductsRepositoryImpl(remoteDataSource: remoteDataSource);
});

/// Use Cases Providers
final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
  final repository = ref.watch(productsRepositoryProvider);
  return GetProductsUseCase(repository: repository);
});

final getProductByIdUseCaseProvider = Provider<GetProductByIdUseCase>((ref) {
  final repository = ref.watch(productsRepositoryProvider);
  return GetProductByIdUseCase(repository: repository);
});

/// Products List Provider
final productsListProvider = FutureProvider<List<ProductEntity>>((ref) async {
  final useCase = ref.watch(getProductsUseCaseProvider);
  return await useCase();
});

/// Product Details Provider
final productDetailsProvider = FutureProvider.family<ProductEntity, String>((ref, id) async {
  final useCase = ref.watch(getProductByIdUseCaseProvider);
  return await useCase(id);
});
