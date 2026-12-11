import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_browser/models/browser_model.dart';
import 'package:flutter_browser/models/favorite_model.dart';
import 'package:flutter_browser/models/webview_model.dart';
import 'package:flutter_browser/webview_tab.dart';

WebViewTab _makeTab(String url) {
  return WebViewTab(
    key: GlobalKey(),
    webViewModel: WebViewModel(url: WebUri(url)),
  );
}

void main() {
  group('BrowserModel tab management', () {
    late BrowserModel model;

    setUp(() {
      model = BrowserModel();
    });

    test('addTab appends and focuses the new tab', () {
      model.addTab(_makeTab('https://a.example'));
      model.addTab(_makeTab('https://b.example'));

      expect(model.webViewTabs.length, 2);
      expect(model.getCurrentTabIndex(), 1);
      expect(model.getCurrentTab()!.webViewModel.url.toString(),
          'https://b.example');
    });

    test('closing the current middle tab selects the tab that slid into its slot',
        () {
      model.addTab(_makeTab('https://a.example'));
      model.addTab(_makeTab('https://b.example'));
      model.addTab(_makeTab('https://c.example'));
      model.showTab(1);

      model.closeTab(1);

      expect(model.webViewTabs.length, 2);
      expect(model.getCurrentTabIndex(), 1);
      expect(model.getCurrentTab()!.webViewModel.url.toString(),
          'https://c.example');
    });

    test('closing a background tab keeps the current tab selected', () {
      model.addTab(_makeTab('https://a.example'));
      model.addTab(_makeTab('https://b.example'));
      model.addTab(_makeTab('https://c.example'));
      model.showTab(2);

      model.closeTab(0);

      expect(model.webViewTabs.length, 2);
      expect(model.getCurrentTabIndex(), 1);
      expect(model.getCurrentTab()!.webViewModel.url.toString(),
          'https://c.example');
    });

    test('closing the current last tab falls back to the previous tab', () {
      model.addTab(_makeTab('https://a.example'));
      model.addTab(_makeTab('https://b.example'));

      model.closeTab(1);

      expect(model.getCurrentTabIndex(), 0);
      expect(model.getCurrentTab()!.webViewModel.url.toString(),
          'https://a.example');
    });

    test('every tab index is renumbered after a close', () {
      for (var i = 0; i < 4; i++) {
        model.addTab(_makeTab('https://$i.example'));
      }

      model.closeTab(0);

      for (var i = 0; i < model.webViewTabs.length; i++) {
        expect(model.webViewTabs[i].webViewModel.tabIndex, i);
      }
    });

    test('closing the only tab clears the selection', () {
      model.addTab(_makeTab('https://a.example'));

      model.closeTab(0);

      expect(model.webViewTabs, isEmpty);
      expect(model.getCurrentTabIndex(), -1);
      expect(model.getCurrentTab(), isNull);
    });

    test('out-of-range close is ignored', () {
      model.addTab(_makeTab('https://a.example'));

      model.closeTab(5);
      model.closeTab(-1);

      expect(model.webViewTabs.length, 1);
      expect(model.getCurrentTabIndex(), 0);
    });
  });

  group('BrowserModel favorites', () {
    late BrowserModel model;

    setUp(() {
      model = BrowserModel();
    });

    test('containsFavorite matches by URL, not by instance', () {
      final favorite = FavoriteModel(
          url: WebUri('https://a.example'), title: 'A');

      model.addFavorite(favorite);

      expect(
        model.containsFavorite(
            FavoriteModel(url: WebUri('https://a.example'), title: 'Other')),
        isTrue,
      );
      expect(
        model.containsFavorite(
            FavoriteModel(url: WebUri('https://b.example'), title: 'B')),
        isFalse,
      );
    });

    test('removeFavorite removes an equal-URL favorite', () {
      model.addFavorite(
          FavoriteModel(url: WebUri('https://a.example'), title: 'A'));

      model.removeFavorite(
          FavoriteModel(url: WebUri('https://a.example'), title: 'A'));

      expect(model.favorites, isEmpty);
    });
  });

  group('BrowserSettings serialization', () {
    test('round-trips through a map', () {
      final settings = BrowserSettings(
        homePageEnabled: true,
        customUrlHomePage: 'https://home.example',
        debuggingEnabled: true,
      );

      final restored = BrowserSettings.fromMap(settings.toMap())!;

      expect(restored.homePageEnabled, isTrue);
      expect(restored.customUrlHomePage, 'https://home.example');
      expect(restored.debuggingEnabled, isTrue);
      expect(restored.searchEngine, settings.searchEngine);
    });

    test('fromMap returns null for null input', () {
      expect(BrowserSettings.fromMap(null), isNull);
    });

    test('getSettings returns a copy that does not mutate the model', () {
      final model = BrowserModel();
      final copy = model.getSettings();
      copy.homePageEnabled = true;

      expect(model.getSettings().homePageEnabled, isFalse);
    });
  });
}
