import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';

final class HomeSummaryModel {
  const HomeSummaryModel({required this.visitCount});

  final int visitCount;

  HomeSummary toEntity() => HomeSummary(visitCount: visitCount);
}
