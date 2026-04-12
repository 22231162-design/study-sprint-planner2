import 'package:flutter_test/flutter_test.dart';
import 'package:study_sprint_planner/app.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const StudySprintPlannerApp());

    expect(find.text('Study Sprint Planner'), findsOneWidget);
    expect(find.text('Generate Plan'), findsOneWidget);
  });
}
