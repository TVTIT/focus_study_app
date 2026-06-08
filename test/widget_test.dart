import 'package:flutter_test/flutter_test.dart';
import 'package:focus_study_app/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FocusStudyApp());
    expect(find.text('Tập Trung'), findsWidgets);
  });
}
