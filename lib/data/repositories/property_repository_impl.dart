import 'package:real_estate_app/core/errors/failure.dart';
import 'package:real_estate_app/data/datasources/local/property_local_datasource.dart';
import 'package:real_estate_app/data/datasources/remote/property_remote_datasource.dart';
import 'package:real_estate_app/domain/entities/property_entity.dart';
import 'package:real_estate_app/domain/repositories/property_repository.dart';

/// Repository implementation — wire datasources when adding business logic.
class PropertyRepositoryImpl implements PropertyRepository {
  PropertyRepositoryImpl({
    PropertyRemoteDataSource? remoteDataSource,
    PropertyLocalDataSource? localDataSource,
  })  : _remote = remoteDataSource ?? PropertyRemoteDataSourceImpl(),
        _local = localDataSource ?? PropertyLocalDataSourceImpl();

  final PropertyRemoteDataSource _remote;
  final PropertyLocalDataSource _local;

  @override
  Future<({List<PropertyEntity>? data, Failure? failure})> getProperties() async {
    // ignore: unused_local_variable
    final _ = (_remote, _local);
    return (data: null, failure: const Failure(message: 'Not implemented'));
  }

  @override
  Future<({PropertyEntity? data, Failure? failure})> getPropertyById(
    String id,
  ) async {
    return (data: null, failure: const Failure(message: 'Not implemented'));
  }
}
