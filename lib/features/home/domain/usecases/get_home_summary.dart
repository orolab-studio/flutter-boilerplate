import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/domain/repositories/home_repository.dart';

final class GetHomeSummary {
  const GetHomeSummary(this._homeRepository);

  final HomeRepository _homeRepository;

  Future<Result<HomeSummary>> call() {
    return _homeRepository.loadHomeSummary();
  }
}
