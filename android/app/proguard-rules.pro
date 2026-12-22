# Keep Google Mobile Ads classes safe during R8 minification
-keep class com.google.android.gms.ads.** { *; }
-keep public class com.google.android.gms.ads.identifier.** { *; }

# Keep flutter_pdfview native classes
-keep class io.endigo.plugins.pdfviewflutter.** { *; }
