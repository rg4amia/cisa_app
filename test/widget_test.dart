import 'package:flutter_test/flutter_test.dart';
import 'package:cisa_app/app/app.dart';

void main() {
  testWidgets('l app affiche le tableau de bord CISA', (tester) async {
    await tester.pumpWidget(const CisaApp());

    expect(find.text('Aujourd’hui'), findsOneWidget);
    expect(find.text('Modules CISA'), findsNothing);
    expect(find.text('QCM d’entraînement'), findsNothing);
  });
}
