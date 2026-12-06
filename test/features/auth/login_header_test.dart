import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:next_on/features/auth/presentation/widgets/login_header.dart';
import 'package:next_on/l10n/generated/app_localizations.dart';

import '../../support/test_asset_bundle.dart';

/// The brand block of the login screen shows the Nexton logo of the website:
/// the launcher tile and the "NEXTON>" wordmark.
void main() {
  Future<void> pumpHeader(WidgetTester tester) async {
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: TestAssetBundle(),
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const Scaffold(body: LoginHeader()),
        ),
      ),
    );
    await tester.pump();
  }

  Iterable<String> shownAssets(WidgetTester tester) => tester
      .widgetList<Image>(find.byType(Image))
      .map((image) => image.image)
      .whereType<AssetImage>()
      .map((asset) => asset.assetName);

  testWidgets('shows the launcher tile and the wordmark, in that order', (
    tester,
  ) async {
    await pumpHeader(tester);

    expect(shownAssets(tester), [
      LoginHeader.tileAsset,
      LoginHeader.wordmarkAsset,
    ]);
  });

  testWidgets('the wordmark is read out as the brand name, the tile is not', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpHeader(tester);

    expect(find.bySemanticsLabel('NEXTON'), findsOneWidget);
    handle.dispose();
  });

  // TestAssetBundle answers every key, so a wrong path would still pass above.
  test('both logo files are in the folder pubspec.yaml ships', () {
    expect(File(LoginHeader.tileAsset).existsSync(), isTrue);
    expect(File(LoginHeader.wordmarkAsset).existsSync(), isTrue);
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('- assets/images/'),
    );
  });
}
