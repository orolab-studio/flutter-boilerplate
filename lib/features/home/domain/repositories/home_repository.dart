import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';

abstract interface class HomeRepository {
  Future<Result<HomeSummary>> loadHomeSummary();
}
