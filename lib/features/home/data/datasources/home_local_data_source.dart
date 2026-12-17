import 'package:flutter_boilerplate/core/constants/storage_keys.dart';
import 'package:flutter_boilerplate/features/home/data/models/home_summary_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class HomeLocalDataSource {
  Future<HomeSummaryModel> readHomeSummary();
}

final class SharedPreferencesHomeLocalDataSource
    implements HomeLocalDataSource {
  const SharedPreferencesHomeLocalDataSource(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  @override
  Future<HomeSummaryModel> readHomeSummary() async {
    final int previousVisitCount =
        _sharedPreferences.getInt(StorageKeys.homeVisitCount) ?? 0;
    final int visitCount = previousVisitCount + 1;
    await _sharedPreferences.setInt(StorageKeys.homeVisitCount, visitCount);
    return HomeSummaryModel(visitCount: visitCount);
  }
}
