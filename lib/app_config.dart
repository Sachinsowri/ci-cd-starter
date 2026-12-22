enum Flavor { dev, prod }

class AppConfig {
  const AppConfig(this.flavor);

  final Flavor flavor;

  String get title => flavor == Flavor.dev ? 'Starter Dev' : 'Starter';

  bool get showDebugBanner => flavor == Flavor.dev;
}
