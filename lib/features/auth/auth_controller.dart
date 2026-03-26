import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/storage/local_storage.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._storage);

  final LocalStorage _storage;

  bool _isLoggedIn = false;
  String? _displayName;
  String? _avatarSeed;

  bool get isLoggedIn => _isLoggedIn;
  String get displayName => _displayName ?? '游客';
  String get avatarSeed => _avatarSeed ?? 'G';

  void restoreSession() {
    _isLoggedIn = _storage.isLoggedIn;
    _displayName = _storage.displayName;
    _avatarSeed = _storage.avatarSeed;
  }

  Future<void> login(String name) async {
    final safeName = name.trim().isEmpty ? 'Flutter 新同学' : name.trim();
    final seed = safeName.substring(0, 1).toUpperCase();

    _isLoggedIn = true;
    _displayName = safeName;
    _avatarSeed = seed;

    await _storage.saveLogin(displayName: safeName, avatarSeed: seed);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _displayName = null;
    _avatarSeed = null;
    await _storage.clearLogin();
    notifyListeners();
  }

  Color avatarColor() {
    final colors = <Color>[
      const Color(0xFF0B7285),
      const Color(0xFF2B8A3E),
      const Color(0xFF9C36B5),
      const Color(0xFFE67700),
      const Color(0xFFC2255C),
    ];

    return colors[Random(avatarSeed.codeUnitAt(0)).nextInt(colors.length)];
  }
}
