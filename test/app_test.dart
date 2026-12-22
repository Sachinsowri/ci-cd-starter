import 'package:flutter_cicd_starter/app.dart';
import 'package:flutter_cicd_starter/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the active flavor', (tester) async {
    await tester.pumpWidget(const StarterApp(config: AppConfig(Flavor.dev)));
    expect(find.text('Flavor: dev'), findsOneWidget);
  });
}
