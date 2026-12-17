import 'package:flutter_test/flutter_test.dart';
import 'package:chess_coach/main.dart';

void main() {
  testWidgets('Chess Coach home screen loads', (tester) async {
    await tester.pumpWidget(const ChessCoachApp());

    expect(find.text('Master the Game.'), findsOneWidget);
    expect(find.text('Learning Levels'), findsOneWidget);

    expect(find.text('Your Chess Journey Starts Here'), findsOneWidget);

    expect(find.text('Beginner'), findsOneWidget);
    expect(find.text('Intermediate'), findsOneWidget);

    expect(find.text('Explore Modules'), findsOneWidget);
    expect(find.text('Openings'), findsOneWidget);
    expect(find.text('Strategies'), findsOneWidget);
    expect(find.text('Traps'), findsOneWidget);
  });
}
