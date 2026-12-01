import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_v/src/app.dart';
import 'package:font_v/src/controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'controller_test.dart' show TestFonts;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final (preferredLocales, expectedLanguage) in [
    ([const Locale('en', 'GB')], 'en'),
    ([const Locale('ko', 'KR')], 'ko'),
    ([const Locale('ja', 'JP')], 'en'),
    (<Locale>[], 'en'),
    ([const Locale('fr'), const Locale('ko', 'KR'), const Locale('en')], 'ko'),
    ([const Locale('ja'), const Locale('en', 'GB'), const Locale('ko')], 'en'),
  ]) {
    testWidgets(
      'system locales $preferredLocales resolve to $expectedLanguage',
      (tester) async {
        tester.platformDispatcher.localesTestValue = preferredLocales;
        addTearDown(tester.platformDispatcher.clearLocalesTestValue);
        final c = FontController(service: TestFonts());
        await tester.pumpWidget(FontVApp(controller: c));
        await tester.pumpAndSettle();
        final appContext = tester.element(find.byType(Scaffold).first);
        expect(
          Localizations.localeOf(appContext).languageCode,
          expectedLanguage,
        );
        expect(
          find.text(expectedLanguage == 'ko' ? '설정' : 'Settings'),
          findsOneWidget,
        );
        expect(find.byType(AppBar).evaluate().single.widget is AppBar, true);
        expect(
          find.descendant(of: find.byType(AppBar), matching: find.byType(Chip)),
          findsNothing,
        );
      },
    );
  }

  for (final (language, label, fragment) in [
    ('en', 'Settings', '#english'),
    ('ko', '설정', ''),
  ]) {
    testWidgets('privacy policy opens in $language', (tester) async {
      tester.platformDispatcher.localesTestValue = [Locale(language)];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger = tester.binding.defaultBinaryMessenger;
      String? launchedUrl;
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'launch');
        launchedUrl = call.arguments['url'] as String;
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      await tester.pumpWidget(
        FontVApp(controller: FontController(service: TestFonts())),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      final policy = find.byKey(const Key('privacy-policy'));
      await tester.scrollUntilVisible(
        policy,
        200,
        scrollable: find.descendant(
          of: find.byType(SettingsPanel),
          matching: find.byType(Scrollable),
        ),
      );
      await tester.tap(policy);
      await tester.pumpAndSettle();

      expect(
        launchedUrl,
        'https://jhoon-dev.github.io/font-v/privacy/$fragment',
      );
    });
  }

  testWidgets('settings switch language immediately and persist override', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.platformDispatcher.localesTestValue = [const Locale('en')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final c = FontController(service: TestFonts());
    await tester.pumpWidget(FontVApp(controller: c));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('app-language')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('한국어').last);
    await tester.pumpAndSettle();
    expect(c.language, AppLanguage.ko);
    expect(find.text('언어'), findsOneWidget);
    expect(find.text('설정'), findsOneWidget);
    await c.flushSettings();
    final restored = FontController(service: TestFonts());
    await restored.initialize();
    expect(restored.language, AppLanguage.ko);
    restored.dispose();
    tester.platformDispatcher.localesTestValue = [
      const Locale('ja'),
      const Locale('en', 'GB'),
    ];
    await tester.pumpAndSettle();
    expect(find.text('언어'), findsOneWidget);
    await tester.tap(find.byKey(const Key('app-language')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('시스템 설정').last);
    await tester.pumpAndSettle();
    expect(c.language, AppLanguage.system);
    expect(find.text('Language'), findsOneWidget);
    await c.flushSettings();
    expect(tester.takeException(), isNull);
  });
}
