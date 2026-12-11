// Smoke test for the app root. The old generated counter test referenced
// widgets that do not exist in this app, so it always failed.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_browser/main.dart';
import 'package:flutter_browser/models/browser_model.dart';
import 'package:flutter_browser/models/webview_model.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('app builds without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => WebViewModel()),
          ChangeNotifierProxyProvider<WebViewModel, BrowserModel>(
            create: (_) => BrowserModel(),
            update: (_, webViewModel, browserModel) {
              browserModel!.setCurrentWebViewModel(webViewModel);
              return browserModel;
            },
          ),
        ],
        child: const FlutterBrowserApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
