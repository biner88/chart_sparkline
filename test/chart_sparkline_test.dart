import 'package:chart_sparkline/chart_sparkline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders a sparkline with points and grid lines', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Center(
        child: SizedBox(
          width: 300,
          height: 100,
          child: Sparkline(
            data: [0, 1, 0.5],
            pointsMode: PointsMode.all,
            gridLinesEnable: true,
          ),
        ),
      ),
    ));

    expect(find.byType(Sparkline), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
