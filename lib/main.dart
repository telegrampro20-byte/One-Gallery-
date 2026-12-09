// One Gallery - a liquid-glass photo & video manager.
// Single-file Flutter app.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

// ──────────────────────────────────────────────────────────────
// ENTRY
// ──────────────────────────────────────────────────────────────
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const OneGalleryApp());
}

// ──────────────────────────────────────────────────────────────
// THEME CONTROLLER
// ──────────────────────────────────────────────────────────────
class ThemeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.dark;
  Color _accent = const Color(0xFF7A5CFF);
  bool _reducedMotion = false;
  double _glassOpacity = 0.55;
  bool _highGloss = true;

  ThemeMode get mode => _mode;
  Color get accent => _accent;
  bool get reducedMotion => _reducedMotion;
  double get glassOpacity => _glassOpacity;
  bool get highGloss => _highGloss;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    _mode = ThemeMode.values[p.getInt('themeMode') ?? 2];
    _accent = Color(p.getInt('accent') ?? 0xFF7A5CFF);
    _reducedMotion = p.getBool('reducedMotion') ?? false;
    _glassOpacity = p.getDouble('glassOpacity') ?? 0.55;
    _highGloss = p.getBool('highGloss') ?? true;
    notifyListeners();
  }

  Future<void> setMode(ThemeMode m) async {
    _mode = m;
    notifyListeners();
    (await SharedPreferences.getInstance()).setInt('themeMode', m.index);
  }

  Future<void> setAccent(Color c) async {
    _accent = c;
    notifyListeners();
    (await SharedPreferences.getInstance()).setInt('accent', c.value);
  }

  Future<void> setReducedMotion(bool v) async {
    _reducedMotion = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setBool('reducedMotion', v);
  }

  Future<void> setGlassOpacity(double v) async {
    _glassOpacity = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setDouble('glassOpacity', v);
  }

  Future<void>
