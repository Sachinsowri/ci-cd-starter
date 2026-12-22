import 'package:flutter_cicd_starter/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dev has its own title and debug banner', () {
    const config = AppConfig(Flavor.dev);
    expect(config.title, 'Starter Dev');
    expect(config.showDebugBanner, isTrue);
  });

  test('prod hides the debug banner', () {
    expect(const AppConfig(Flavor.prod).showDebugBanner, isFalse);
  });
}
