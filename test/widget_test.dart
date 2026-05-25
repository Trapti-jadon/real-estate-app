import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';
import 'package:real_estate_app/main.dart';
import 'package:real_estate_app/config/app_config.dart';

void main() {
  testWidgets('App shows splash screen', (WidgetTester tester) async {
    await GetStorage.init();
    await tester.pumpWidget(const RealEstateApp());
    await tester.pump();

    expect(find.text(AppConfig.appName), findsOneWidget);
  });
}
