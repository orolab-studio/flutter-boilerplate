import 'package:flutter/foundation.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/core/state/view_state.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/domain/usecases/get_home_summary.dart';

final class HomeViewModel extends ChangeNotifier {
  HomeViewModel({required this._getHomeSummary});

  final GetHomeSummary _getHomeSummary;

  ViewState _viewState = ViewState.initial;
  HomeSummary? _summary;

  ViewState get viewState => _viewState;

  HomeSummary? get summary => _summary;

  bool get isLoading => _viewState == ViewState.loading;

  bool get hasError => _viewState == ViewState.error;

  Future<void> loadHomeSummary() async {
    _viewState = ViewState.loading;
    notifyListeners();
    final Result<HomeSummary> result = await _getHomeSummary();
    final HomeSummary? loadedSummary = result.valueOrNull;
    if (loadedSummary != null) {
      _summary = loadedSummary;
      _viewState = ViewState.loaded;
    } else {
      _viewState = ViewState.error;
    }
    notifyListeners();
  }
}
