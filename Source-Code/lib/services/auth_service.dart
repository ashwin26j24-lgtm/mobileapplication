import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import 'password_hasher.dart';

/// Result returned by local login and registration actions.
class AuthResult {
  const AuthResult({
    required this.success,
    required this.message,
    this.user,
  });

  final bool success;
  final String message;
  final UserAccount? user;
}

/// Offline authentication service backed by SharedPreferences and salted SHA-256.
class AuthService {
  const AuthService();

  static const String _accountsKey = 'askora_local_accounts_v1';
  static const String _activeSessionKey = 'askora_active_session_v1';

  Future<List<UserAccount>> _loadAccounts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_accountsKey);
      if (raw == null || raw.isEmpty) return [];
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(UserAccount.fromMap)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveAccounts(List<UserAccount> accounts) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(accounts.map((a) => a.toMap()).toList());
      await prefs.setString(_accountsKey, encoded);
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }

  Future<void> _saveSession(UserAccount? user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (user == null) {
        await prefs.remove(_activeSessionKey);
      } else {
        await prefs.setString(_activeSessionKey, jsonEncode(user.toMap()));
      }
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }

  Future<UserAccount?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_activeSessionKey);
      if (raw == null || raw.isEmpty) return null;
      return UserAccount.fromMap(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<AuthResult> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final trimmedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();

    if (trimmedName.length < 2) {
      return const AuthResult(
        success: false,
        message: 'Please enter your full name.',
      );
    }
    if (!normalizedEmail.contains('@') || !normalizedEmail.contains('.')) {
      return const AuthResult(
        success: false,
        message: 'Please enter a valid email address.',
      );
    }
    if (password.length < 6) {
      return const AuthResult(
        success: false,
        message: 'Password must be at least 6 characters.',
      );
    }

    final accounts = await _loadAccounts();
    if (accounts.any((a) => a.email == normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists on this device.',
      );
    }

    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hashPassword(password, salt);
    final account = UserAccount(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      fullName: trimmedName,
      email: normalizedEmail,
      passwordHash: hash,
      salt: salt,
      isGuest: false,
      createdAtIso: DateTime.now().toIso8601String(),
    );

    accounts.add(account);
    await _saveAccounts(accounts);
    await _saveSession(account);

    return AuthResult(
      success: true,
      message: 'Account created locally.',
      user: account,
    );
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final accounts = await _loadAccounts();

    UserAccount? match;
    for (final account in accounts) {
      if (account.email == normalizedEmail) {
        match = account;
        break;
      }
    }

    if (match == null) {
      return const AuthResult(
        success: false,
        message: 'No local account found for this email.',
      );
    }

    final valid = PasswordHasher.verify(password, match.salt, match.passwordHash);
    if (!valid) {
      return const AuthResult(
        success: false,
        message: 'Incorrect password. Please try again.',
      );
    }

    await _saveSession(match);
    return AuthResult(
      success: true,
      message: 'Signed in successfully.',
      user: match,
    );
  }

  Future<UserAccount> continueAsGuest() async {
    final guest = UserAccount.guest();
    await _saveSession(guest);
    return guest;
  }

  Future<UserAccount?> updateProfileName({
    required UserAccount currentUser,
    required String newName,
  }) async {
    final trimmed = newName.trim();
    if (trimmed.length < 2) return null;

    final updated = currentUser.copyWith(fullName: trimmed);
    if (!currentUser.isGuest) {
      final accounts = await _loadAccounts();
      final nextAccounts = accounts.map((a) {
        if (a.id == currentUser.id) return updated;
        return a;
      }).toList();
      await _saveAccounts(nextAccounts);
    }
    await _saveSession(updated);
    return updated;
  }

  Future<void> signOut() async {
    await _saveSession(null);
  }
}
