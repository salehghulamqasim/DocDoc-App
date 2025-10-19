# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified in
# /Users/saleh/development/projects/flutter_advanced_course-development/android/app/proguard-android.txt
# You can find the most recent version of this file from Android Studio.

# Add any specific ProGuard rules for your Flutter app here.
# For example, if you use certain packages that require specific rules,
# you would add them here.

# Flutter specific rules (usually not needed as Flutter handles most of it)
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class * implements io.flutter.plugin.common.Plugin { *; }

# If you use Firebase, you might need these (adjust as per your Firebase setup)
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Example for a common package like `shared_preferences`
# -keep class android.content.SharedPreferences { *; }
# -keep class android.content.SharedPreferences$Editor { *; }

