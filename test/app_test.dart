import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:kr2_abdukadirov/app.dart';
import 'package:kr2_abdukadirov/main_dev.dart' as dev;
import 'package:kr2_abdukadirov/main_prod.dart' as prod;

void main() {
  testWidgets('Dev и prod используют разные заголовки и цвета', (tester) async {
    dev.main();
    await tester.pumpAndSettle();
    expect(find.text('MyApp DEV'), findsOneWidget);
    Color? barColor() =>
        Theme.of(tester.element(find.byType(AppBar)))
            .appBarTheme
            .backgroundColor;
    expect(barColor(), Colors.orange);
    prod.main();
    await tester.pumpAndSettle();
    expect(find.text('MyApp'), findsOneWidget);
    expect(barColor(), isNot(Colors.orange));
  });

  testWidgets('Цель, сброс, перехват исключения и журнал', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    prod.main();
    await tester.pumpAndSettle();
    Future<void> press(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await press('+ 250 мл');
    expect(find.text('250'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await press('+ 500 мл');
    }
    expect(find.text('Цель достигнута!'), findsOneWidget);
    await press('Сбросить');
    expect(find.text('0'), findsOneWidget);
    await press('Ошибка');
    expect(find.text('Ошибка записана в журнал Talker'), findsOneWidget);
    await tester.tap(find.byTooltip('Журнал'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TalkerScreen>(find.byType(TalkerScreen)).talker,
      same(talker),
    );
    final history = talker.history
        .map((event) => event.generateTextMessage())
        .join('\n');
    for (final label in [
      '+ 250 мл',
      '+ 500 мл',
      'Сбросить',
      'Ошибка',
      'Журнал',
    ]) {
      expect(history, contains('Нажата кнопка $label'));
    }
    expect(history, contains('Тестовая ошибка трекера'));
  });
}
