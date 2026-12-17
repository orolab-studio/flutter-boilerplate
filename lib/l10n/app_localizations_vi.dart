// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get homeWelcomeTitle => 'Dựng app tiếp theo nhanh hơn';

  @override
  String get homeWelcomeDescription =>
      'Clean Architecture, MVVM và Provider, với format, lint chặt và không magic value.';

  @override
  String homeVisitCount(int visitCount) {
    return 'Bạn đã mở app này $visitCount lần.';
  }

  @override
  String get homeVisitCountEmpty => 'Đang tải số lần mở app.';

  @override
  String get homeErrorTitle => 'Không tải được trang chủ';

  @override
  String get homeErrorDescription => 'Đã có lỗi khi đọc dữ liệu cục bộ.';

  @override
  String get retry => 'Thử lại';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsThemeTitle => 'Giao diện';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get settingsLanguageTitle => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Hệ thống';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get routeNotFoundTitle => 'Không tìm thấy trang';

  @override
  String get routeNotFoundDescription => 'Route được yêu cầu không tồn tại.';
}
