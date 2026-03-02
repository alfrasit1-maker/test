import 'package:dio/dio.dart';
import 'package:mini_store_app/core/constants/app_constants.dart';
import 'package:mini_store_app/core/error/failures.dart';
import 'package:mini_store_app/features/products/data/models/product_model.dart';

abstract class RemoteProductsDataSource {
  Future<List<ProductModel>> fetchProducts();
  Future<ProductModel> getProductById(String id);
}

class RemoteProductsDataSourceImpl implements RemoteProductsDataSource {
  final Dio _dio;

  RemoteProductsDataSourceImpl({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://fakestoreapi.com',
                connectTimeout: AppConstants.apiTimeout,
                receiveTimeout: AppConstants.apiTimeout,
              ),
            );

  @override
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await _dio.get('/products');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerFailure('خطأ في السيرفر: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await _dio.get('/products/$id');

      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerFailure('خطأ في السيرفر: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw GeneralFailure('خطأ غير متوقع: $e');
    }
  }

  /// معالجة أخطاء Dio
  Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkFailure('انقطع الاتصال. حاول مرة أخرى');
      case DioExceptionType.badResponse:
        return ServerFailure('حدث خطأ في السيرفر');
      case DioExceptionType.connectionError:
        return NetworkFailure('تأكد من اتصالك بالإنترنت');
      default:
        return NetworkFailure('خطأ في الشبكة');
    }
  }
}
