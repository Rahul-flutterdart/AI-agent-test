import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:your_app/your_app.dart';

void main() {
  group('LaunchScreen', () {
    late BuildContext context;

    setUp(() {
      context = TestWidgetsFlutterBinding.instance!.buildContext;
    });

    testWidgets('launch screen should have a launch image and delete button',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: LaunchScreen(),
        ),
      );

      expect(find.byType(Image), findsOneWidget);
      expect(find.byType(Button), findsOneWidget);

      final launchImageFinder = find.byKey('YRO-k0-Ey4');
      final deleteButtonFinder = find.byKey('m5R-3b-t6M');

      expect(launchImageFinder, findsOneWidget);
      expect(deleteButtonFinder, findsOneWidget);
    });

    testWidgets('launch screen should have constraints for launch image',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: LaunchScreen(),
        ),
      );

      final launchImageFinder = find.byKey('YRO-k0-Ey4');
      expect(launchImageFinder, findsOneWidget);

      final constraintFinder =
          find.descendant(ofType: Constraint).firstWhere((constraint) {
        return constraint.firstItem == 'YRO-k0-Ey4' &&
            constraint.secondItem == 'Ze5-6b-2t3';
      });

      expect(constraintFinder, findsOneWidget);
    });
  });
}

class LaunchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('LaunchImage'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text('Delete Forever'),
            ),
          ],
        ),
      ),
    );
  }
}