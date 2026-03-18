import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

Future<void> loadDsGoldenFonts() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();
}

Future<void> pumpDsGolden(
  WidgetTester tester, {
  required Widget child,
  DsThemeVariant variant = DsThemeVariant.light,
  bool highContrast = false,
  double textScale = 1,
  Size surfaceSize = const Size(960, 720),
}) async {
  await tester.binding.setSurfaceSize(surfaceSize);
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: DsTheme.themeData(
        variant: variant,
        highContrast: highContrast,
      ),
      home: Builder(
        builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
            ),
            child: TickerMode(
              enabled: false,
              child: Scaffold(
                backgroundColor: Theme.of(context).colorScheme.surface,
                body: Padding(
                  padding: const EdgeInsets.all(24),
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
    ),
  );

  await tester.pump();
  await tester.pump(const Duration(milliseconds: 150));
}
