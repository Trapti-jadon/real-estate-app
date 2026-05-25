import 'package:get/get.dart';
import 'package:real_estate_app/data/repositories/property_repository_impl.dart';
import 'package:real_estate_app/domain/repositories/property_repository.dart';

/// App-wide dependency injection — register singletons and repositories here.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PropertyRepository>(
      () => PropertyRepositoryImpl(),
      fenix: true,
    );
    // Register other global services (API client, storage, etc.) when needed.
  }
}
