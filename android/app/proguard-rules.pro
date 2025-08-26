# Flutter/Dart
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Firebase (commonly used components)
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Keep Parcelable models (if any)
-keepclassmembers class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Keep Kotlin Metadata
-keepclassmembers class ** {
    @kotlin.Metadata *;
}

# Gson (if using it)
-keep class com.google.gson.** { *; }
-dontwarn com.google.gson.**
