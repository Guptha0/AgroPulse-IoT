# Preserve AgroPulse native MethodChannel / EventChannel bridges and entrypoints
-keep class com.greenhouse.iot.greenhouse_iot.** { *; }

# Preserve Flutter engine JNI bindings, embedding classes, and plugins
-keep class io.flutter.** { *; }
-keep class dev.fluttercommunity.plus.** { *; }
-dontwarn io.flutter.**
-dontwarn com.google.android.play.core.**
