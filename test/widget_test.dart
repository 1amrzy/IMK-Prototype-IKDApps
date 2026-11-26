import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ikd_prototype/main.dart';

void main() {
  setUpAll(() async {
    final font = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'));
    await font.load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  testWidgets('Demo navigates, hides identity, and enforces the lock PIN', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const IkdApp());
    await tester.tap(find.text('Lewati'));
    await tester.pumpAndSettle();
    expect(find.text('PENDUDUK CONTOH'), findsNothing);
    await expectLater(
      find.byType(IkdApp),
      matchesGoldenFile('goldens/home.png'),
    );
    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();
    expect(find.text('PENDUDUK CONTOH'), findsOneWidget);
    await tester.tap(find.text('Biodata'));
    await tester.pumpAndSettle();
    expect(find.text('0000000000000001'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kunci'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '000000');
    await tester.tap(find.text('Buka kunci'));
    await tester.pumpAndSettle();
    expect(find.text('Aplikasi Terkunci'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '123456');
    await tester.tap(find.text('Buka kunci'));
    await tester.pumpAndSettle();
    expect(find.text('Menu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Name search uses local records', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: NameSearch())),
    );
    await tester.enterText(find.byType(TextField), 'contoh');
    await tester.tap(find.text('Cari'));
    await tester.pump();
    expect(find.text('3 nama ditemukan dalam 3 data contoh.'), findsOneWidget);
  });

  testWidgets('Onboarding fits a compact phone and contacts can be edited', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const IkdApp());
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Lewati'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ubah Email'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'demo@contoh.test');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('demo@contoh.test'), findsOneWidget);
    await Scrollable.ensureVisible(
      tester.element(find.text('Ubah PIN')),
      alignment: .4,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ubah PIN'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), '123456');
    await tester.enterText(find.byType(TextField).at(1), '654321');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kunci'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '654321');
    await tester.tap(find.text('Buka kunci'));
    await tester.pumpAndSettle();
    expect(find.text('Aplikasi Terkunci'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
