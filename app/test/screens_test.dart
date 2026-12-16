// Opens every route on a phone-sized screen (portrait + landscape) and fails
// if Flutter reports an error such as "RenderFlex overflowed".
// Run:  flutter test
// Screenshots for checking against the mockup:  flutter test --update-goldens
import 'dart:io';

import 'package:expirymate/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const List<String> routes = [
  '/splash',
  '/login',
  '/register',
  '/forgot-password',
  '/home',
  '/add',
  '/add/subscription',
  '/add/food',
  '/add/warranty',
  '/add/cosmetic',
  '/add/general?category=5',
  '/category/subscription',
  '/category/food',
  '/category/warranty',
  '/category/cosmetic',
  '/category/other',
  '/item/5',
  '/calendar',
  '/recipes',
  '/recipes/1',
  '/notifications',
  '/settings/notifications',
  '/summary',
  '/profile',
  '/profile/edit',
  '/profile/password',
  '/categories',
  '/categories/new',
  '/history',
  '/quick-tools',
  '/admin',
  '/admin/recipes',
];

Future<void> _loadFont(String family, List<String> files) async {
  final FontLoader loader = FontLoader(family);
  for (final String f in files) {
    final List<int> bytes = File(f).readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(Uint8List.fromList(bytes))));
  }
  await loader.load();
}

void main() {
  setUpAll(() async {
    await _loadFont('IBMPlexSansThaiLooped', [
      'assets/fonts/IBMPlexSansThaiLooped-Regular.ttf',
      'assets/fonts/IBMPlexSansThaiLooped-Medium.ttf',
      'assets/fonts/IBMPlexSansThaiLooped-SemiBold.ttf',
      'assets/fonts/IBMPlexSansThaiLooped-Bold.ttf',
    ]);
    final String? icons = Platform.environment['MATERIAL_ICONS_FONT'];
    if (icons != null) await _loadFont('MaterialIcons', [icons]);
  });

  final bool shots = autoUpdateGoldenFiles;

  for (final bool landscape in [false, true]) {
    for (final String route in routes) {
      final String name =
          '${landscape ? 'land' : 'port'}_${route.replaceAll(RegExp(r'[/?=]+'), '_')}';

      testWidgets('no layout error: $name', (tester) async {
        // Medium Phone: 412 x 915 dp
        tester.view.devicePixelRatio = 1.0;
        tester.view.physicalSize =
            landscape ? const Size(915, 412) : const Size(412, 915);
        addTearDown(tester.view.reset);

        await tester.pumpWidget(const LinkPage());
        final BuildContext context = tester.element(find.byType(Navigator).first);
        GoRouter.of(context).go(route);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        if (shots && !landscape) {
          // Decode the asset pictures so they appear in the screenshot.
          await tester.runAsync(() async {
            for (final Element e in find.byType(Image).evaluate()) {
              final Image image = e.widget as Image;
              await precacheImage(image.image, e);
            }
          });
          await tester.pump();
          await expectLater(
            find.byType(LinkPage),
            matchesGoldenFile('goldens/$name.png'),
          );
        }

        expect(tester.takeException(), isNull);

        // Leave the splash page so its 2-second timer does not stay pending.
        GoRouter.of(context).go('/login');
        await tester.pump(const Duration(seconds: 3));
      });
    }
  }
}
