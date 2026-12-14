# R8 rules for the release build (minifyEnabled = true).

# Flutter references Play Core only for deferred components, which this app does not use.
-dontwarn com.google.android.play.core.**
-dontwarn io.flutter.embedding.engine.deferredcomponents.**

# Keep annotations and generic signatures used by plugins through reflection.
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod
