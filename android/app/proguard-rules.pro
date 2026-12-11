# Flutter / Dart entrypoints must be kept.
-keep class io.flutter.** { *; }
-dontwarn io.flutter.embedding.**

# flutter_inappwebview: JavaScript bridge, WebView clients and settings
# are reached reflectively from the platform side.
-keep class com.pichillilorenzo.** { *; }
-keepattributes *JavascriptInterface*
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepclassmembers class * extends android.webkit.WebViewClient {
    public void *(android.webkit.WebView, java.lang.String, android.graphics.Bitmap);
    public boolean *(android.webkit.WebView, java.lang.String);
    public void *(android.webkit.WebView, java.lang.String);
}
-dontwarn android.window.BackEvent

# flutter_downloader keeps a static plugin registrant callback.
-keep class vn.hunghd.flutterdownloader.** { *; }

# MainActivity is referenced from AndroidManifest.xml.
-keep class com.thawdezin.frowser.MainActivity { *; }
