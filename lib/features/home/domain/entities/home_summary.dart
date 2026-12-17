final class HomeSummary {
  const HomeSummary({required this.visitCount});

  final int visitCount;

  bool get isFirstVisit => visitCount <= 1;

  @override
  bool operator ==(Object other) {
    return other is HomeSummary && other.visitCount == visitCount;
  }

  @override
  int get hashCode => visitCount.hashCode;
}
