import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:executive_thread/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // We use a dummy widget that doesn't load network images to avoid errors in tests
    await tester.pumpWidget(const ExecutiveThreadApp());

    // Verify the app bar title
    expect(find.text('The Executive Thread'), findsOneWidget);

    // Verify that the filter chips are present
    expect(find.text('All Chats'), findsOneWidget);
    expect(find.text('Unread'), findsOneWidget);
    expect(find.text('Groups'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);

    // Verify some chat names are present from mock data
    expect(find.text('Sarah Jenkins'), findsOneWidget);
    expect(find.text('Product Strategy Sync'), findsOneWidget);
    expect(find.text('Director David'), findsOneWidget);

    // Check for FAB
    expect(find.byType(FloatingActionButton), findsOneWidget);

    // Check for BottomNavigationBar
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Contacts'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  }, skip: false);
}
