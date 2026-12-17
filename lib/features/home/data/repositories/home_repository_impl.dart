import 'package:flutter_boilerplate/core/errors/app_failure.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/home/data/datasources/home_local_data_source.dart';
import 'package:flutter_boilerplate/features/home/data/models/home_summary_model.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/domain/repositories/home_repository.dart';

final class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._localDataSource);

  final HomeLocalDataSource _localDataSource;

  @override
  Future<Result<HomeSummary>> loadHomeSummary() async {
    try {
      final HomeSummaryModel summaryModel = await _localDataSource
          .readHomeSummary();
      return Success<HomeSummary>(summaryModel.toEntity());
    } on Exception {
      return const Failure<HomeSummary>(StorageFailure());
    }
  }
}
