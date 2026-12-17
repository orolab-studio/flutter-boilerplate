import 'package:flutter_boilerplate/core/state/view_state.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/domain/usecases/get_home_summary.dart';
import 'package:flutter_boilerplate/features/home/presentation/home_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  test('loads the home summary into loaded state', () async {
    final FakeHomeRepository repository = FakeHomeRepository(
      summary: const HomeSummary(visitCount: 3),
    );
    final HomeViewModel viewModel = HomeViewModel(
      getHomeSummary: GetHomeSummary(repository),
    );

    await viewModel.loadHomeSummary();

    expect(viewModel.viewState, ViewState.loaded);
    expect(viewModel.summary?.visitCount, 3);
  });

  test('moves to error state when the repository fails', () async {
    final FakeHomeRepository repository = FakeHomeRepository()
      ..shouldFail = true;
    final HomeViewModel viewModel = HomeViewModel(
      getHomeSummary: GetHomeSummary(repository),
    );

    await viewModel.loadHomeSummary();

    expect(viewModel.viewState, ViewState.error);
    expect(viewModel.summary, isNull);
  });
}
