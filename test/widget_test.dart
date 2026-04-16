import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// 1. Имя пакета ДОЛЖНО совпадать с именем в pubspec.yaml (у тебя cook_cross_1)
import 'package:cook_cross_1/main.dart';

void main() {
  testWidgets('Yummy smoke test', (WidgetTester tester) async {
    // 2. Класс должен быть Yummy (с большой буквы), как в main.dart
    await tester.pumpWidget(const Yummy());

    // 3. Проверяем заголовок в AppBar
    expect(find.text('Yummy'), findsOneWidget);

    // 4. Проверяем наличие нижней навигации
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}