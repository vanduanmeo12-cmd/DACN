import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;

class AppConstants {
  static String get apiBaseUrl {
    if (kIsWeb) {
      return 'http://localhost/backend_php_api';
    }
    if (Platform.isAndroid) {
      // Android Emulator maps host machine's localhost to 10.0.2.2
      return 'http://10.0.2.2/backend_php_api';
    }
    return 'http://localhost/backend_php_api';
  }
}

class AppColors {
  // Modern gradient colors
  static const Color primary = Color(0xFF667eea); // blue
  static const Color secondary = Color(0xFF764ba2); // purple
  static const Color accent = Color(0xFFf093fb); // pink
  static const Color surface = Color(0xFFf8fafc); // light gray
  static const Color background = Color(0xFFf8fafc); // light gray background
  static const Color onSurface = Color(0xFF2d3748); // dark gray
  static const Color textGray = Color(0xFF718096);
  static const Color textPrimary = Color(0xFF2d3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color error = Color(0xFFB3261E);
  static const Color onError = Color(0xFFFFFFFF);
  
  // Additional modern colors
  static const Color lightBlue = Color(0xFFE3F2FD);
  static const Color lightPink = Color(0xFFFCE4EC);
  static const Color lightGreen = Color(0xFFE8F5E8);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFFff9a9e)],
  );
  
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, secondary, accent],
  );
}

