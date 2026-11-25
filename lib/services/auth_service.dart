import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:buddy/services/app_init_helper.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/debt_service.dart';
import 'package:buddy/services/draft_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/notification_service.dart';
import 'package:buddy/services/sync_status_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/user_profile_repository.dart';

class AccountExistsException implements Exception {
  final String email;
  final AuthCredential? credential;
  const AccountExistsException({required this.email, this.credential});

  @override
  String toString() => 'An account already exists for $email';
}

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Firebase OAuth 2.0 Web Client ID for buddy-expense-tracker
  // Required to obtain idToken for Firebase Authentication on Android and Web
  static const String _webClientId =
      '902883106258-a2mv3q4vtap7jnf71rvntpmardlai6lk.apps.googleusercontent.com';

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    clientId: kIsWeb ? _webClientId : null,
    serverClientId: _webClientId,
    scopes: ['email', 'profile'],
  );
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Check if user is guest
  Future<bool> isGuestUser() async {
    final user = _auth.currentUser;
    if (user != null && user.isAnonymous) return true;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isGuest') ?? false;
  }

  bool get isCurrentGuest => _auth.currentUser?.isAnonymous ?? false;

  // Sign up with email and password
  // Sign up with email and password
  Future<UserCredential?> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // Create user in Firebase Auth
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Update display name
      await userCredential.user?.updateDisplayName(name);

      // Save user data to Firestore (with error handling)
      try {
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
          'isGuest': false,
          'languageCode': LocaleService.currentCode,
          'hasExplicitlySelectedLanguage':
              LocaleService.hasExplicitlySelectedLanguage ||
                  LocaleService.currentCode != 'en',
        });
        debugPrint('✅ User data saved to Firestore');
      } catch (firestoreError) {
        // Log Firestore error but don't fail the sign-up
        debugPrint(
          '⚠️ Failed to save to Firestore (non-critical): $firestoreError',
        );
      }

      // Save to SharedPreferences (always do this regardless of Firestore)
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', name);
      await prefs.setString('email', email);
      await prefs.setBool('is_logged_in', true);
      await prefs.setBool('isGuest', false);
      await prefs.setString('userId', userCredential.user!.uid);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ SignUp Error: $e');
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(email: email, password: password);

      // Determine fallback name priority:
      // 1. Firebase Auth displayName (most reliable)
      // 2. Existing SharedPreferences
      // 3. 'User' as last resort
      final prefs = await SharedPreferences.getInstance();
      String fallbackName = userCredential.user?.displayName ?? 
                           prefs.getString('name') ?? 
                           'User';

      // Get user data via shared UserProfileRepository (avoids redundant users/{uid} reads)
      String userName = fallbackName;
      try {
        final uid = userCredential.user!.uid;
        final userData = await UserProfileRepository.instance.ensureLoaded(uid);
        if (userData != null && userData['name'] != null) {
          userName = userData['name'].toString();
          debugPrint('✅ User data fetched via UserProfileRepository: $userName');
        } else {
          debugPrint('⚠️ User profile missing or no name, using fallback: $fallbackName');
        }
      } catch (firestoreError) {
        // Log Firestore error but don't fail the sign-in
        debugPrint(
          '⚠️ Failed to fetch from Firestore (non-critical): $firestoreError',
        );
        debugPrint('ℹ️ Using fallback username: $fallbackName');
      }

      // Save to SharedPreferences (always do this regardless of Firestore)
      await prefs.setString('name', userName);
      await prefs.setString('email', email);
      await prefs.setBool('is_logged_in', true);
      await prefs.setBool('isGuest', false);
      await prefs.setString('userId', userCredential.user!.uid);

      // Re-initialize app data for this user (ensures data loads after reinstall)
      try {
        await AppInitHelper.reinitializeForUser();
      } catch (e) {
        debugPrint('⚠️ Re-initialization after login failed (non-critical): $e');
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ SignIn Error: $e');
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Ensure clean state before starting
      try {
        await _googleSignIn.signOut();
      } catch (_) {}

      // Trigger the authentication flow — single attempt, no retry
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User cancelled the sign-in
        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      debugPrint('🔑 Google Auth - accessToken: ${googleAuth.accessToken != null ? "present" : "NULL"}');
      debugPrint('🔑 Google Auth - idToken: ${googleAuth.idToken != null ? "present" : "NULL"}');

      if (googleAuth.accessToken == null && googleAuth.idToken == null) {
        throw 'Failed to obtain Google authentication tokens. This usually means the OAuth client is not properly configured for this app signing key.';
      }

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      // Save user data to Firestore (with error handling)
      try {
        // Check if this is a new user
        final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

        if (isNewUser) {
          // Create new user document for new users
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .set({
                'name': userCredential.user!.displayName ?? 'User',
                'email': userCredential.user!.email ?? '',
                'photoURL': userCredential.user!.photoURL,
                'createdAt': FieldValue.serverTimestamp(),
                'isGuest': false,
                'signInMethod': 'google',
                'languageCode': LocaleService.currentCode,
                'hasExplicitlySelectedLanguage':
                    LocaleService.hasExplicitlySelectedLanguage ||
                        LocaleService.currentCode != 'en',
              });
          debugPrint('✅ New Google user created in Firestore');
        } else {
          debugPrint('ℹ️ Existing Google user signed in');
        }
      } catch (firestoreError) {
        // Log Firestore error but don't fail the sign-in
        debugPrint(
          '⚠️ Failed to save to Firestore (non-critical): $firestoreError',
        );
      }

      // Save to SharedPreferences (always do this regardless of Firestore)
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', userCredential.user!.displayName ?? 'User');
      await prefs.setString('email', userCredential.user!.email ?? '');
      await prefs.setBool('is_logged_in', true);
      await prefs.setBool('isGuest', false);
      await prefs.setString('userId', userCredential.user!.uid);
      if (userCredential.user!.photoURL != null) {
        await prefs.setString('photoURL', userCredential.user!.photoURL!);
      }

      // Re-initialize app data for this user (ensures data loads after reinstall)
      try {
        await AppInitHelper.reinitializeForUser();
      } catch (e) {
        debugPrint('⚠️ Re-initialization after Google sign-in failed (non-critical): $e');
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Google Sign-In FirebaseAuthException: code=${e.code} message=${e.message}');
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ Google Sign-In Error: $e');
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('network') || errorStr.contains('connection')) {
        throw 'Network error. Please check your internet connection and try again.';
      } else if (errorStr.contains('canceled') || errorStr.contains('cancelled')) {
        throw 'Sign-in was cancelled. Please try again.';
      } else if (errorStr.contains('credential') || errorStr.contains('token')) {
        throw 'Authentication failed. Please try signing in again.';
      } else if (errorStr.contains('10:') || errorStr.contains('apiexception: 10')) {
        String appSha1 = '';
        try {
          const channel = MethodChannel('notification_channel');
          appSha1 = await channel.invokeMethod<String>('getAppSignatureSha1') ?? '';
        } catch (_) {}
        throw 'Google Sign-In configuration error (code 10). Device app SHA-1 is: $appSha1';
      } else if (errorStr.contains('12500') || errorStr.contains('12501') || errorStr.contains('12502')) {
        throw 'Google Sign-In failed (code in error). Please ensure Google Play Services is up to date.';
      }
      throw 'Failed to sign in with Google: ${e.toString().length > 100 ? e.toString().substring(0, 100) : e}';
    }
  }

  // Continue as Guest (Anonymous Authentication)
  Future<UserCredential?> signInAsGuest() async {
    try {
      final UserCredential userCredential = await _auth.signInAnonymously();

      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', 'Guest User');
      await prefs.setString('email', 'guest@buddy.app');
      await prefs.setBool('is_logged_in', true);
      await prefs.setBool('isGuest', true);
      await prefs.setString('userId', userCredential.user!.uid);

      // Save minimal data to Firestore (with error handling - non-critical)
      try {
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'name': 'Guest User',
          'isGuest': true,
          'createdAt': FieldValue.serverTimestamp(),
          'languageCode': LocaleService.currentCode,
          'hasExplicitlySelectedLanguage':
              LocaleService.hasExplicitlySelectedLanguage ||
                  LocaleService.currentCode != 'en',
        });
        debugPrint('✅ Guest user data saved to Firestore');
      } catch (firestoreError) {
        // Log Firestore error but don't fail the sign-in
        debugPrint(
          '⚠️ Failed to save to Firestore (non-critical): $firestoreError',
        );
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ Guest SignIn Error: $e');
      throw 'Failed to continue as guest. Please try again.';
    }
  }

  /// Number of locally queued writes not yet acknowledged by Firestore.
  int get pendingWritesCount => SyncStatusService.instance.current.totalPendingCount;

  /// Waits up to [timeout] for queued writes to sync. Returns true if flushed.
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    if (!SyncStatusService.instance.current.hasPendingWrites) {
      return true;
    }
    return TransactionRepository.instance.waitForPendingWrites(timeout: timeout);
  }

  // Sign out
  Future<void> signOut({bool waitForSync = true}) async {
    try {
      if (waitForSync && SyncStatusService.instance.current.hasPendingWrites) {
        await TransactionRepository.instance.waitForPendingWrites(
          timeout: const Duration(seconds: 5),
        );
      }

      // Sign out from Google if signed in with Google
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }

      // Sign out from Firebase
      await _auth.signOut();

      // Reset repositories/listeners/session state cleanly (never clear persistence while pending writes exist)
      await TransactionRepository.instance.reset();
      await UserProfileRepository.instance.reset();
      await DebtService.instance.reset();
      await DraftService.resetSession();
      await CommitService.resetSession();
      ImportLimitsService.instance.resetSession();

      // Clear SharedPreferences & native queue ownership
      final prefs = await SharedPreferences.getInstance();
      await NotificationService.clearUserLocalQueue(prefs);
      await prefs.clear();

      // Reset app initialization state
      await AppInitHelper.dispose();
    } catch (e) {
      debugPrint('❌ SignOut Error: $e');
      throw 'Failed to sign out. Please try again.';
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Failed to send password reset email. Please try again.';
    }
  }

  // Helper to safely delete all documents in a subcollection in batches
  Future<void> _deleteSubcollection(CollectionReference collectionRef) async {
    try {
      final snapshot = await collectionRef.get();
      if (snapshot.docs.isEmpty) return;

      const chunkSize = 400;
      final docs = snapshot.docs;
      for (var i = 0; i < docs.length; i += chunkSize) {
        final end = (i + chunkSize < docs.length) ? i + chunkSize : docs.length;
        final chunk = docs.sublist(i, end);
        final batch = _firestore.batch();
        for (final doc in chunk) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }
    } catch (e) {
      debugPrint('⚠️ Error deleting subcollection: $e');
    }
  }

  // Delete account and ALL associated data
  Future<void> deleteAccount({bool skipReauth = false}) async {
    final user = _auth.currentUser;
    if (user == null) throw 'No user is currently signed in.';

    final uid = user.uid;
    final providers = user.providerData.map((p) => p.providerId).toList();

    // 0. Ensure fresh authentication credentials BEFORE touching ANY data.
    if (!skipReauth) {
      if (providers.contains('google.com')) {
        // Attempt silent Google re-authentication first.
        final silentSuccess = await reauthenticate(allowInteractive: false);
        if (!silentSuccess) {
          final lastSignIn = user.metadata.lastSignInTime;
          final isRecent = lastSignIn != null &&
              DateTime.now().difference(lastSignIn).inMinutes < 5;
          if (!isRecent) {
            // Throw before deleting any Firestore or local data!
            throw 'requires-recent-login';
          }
        }
      } else if (providers.contains('password')) {
        final lastSignIn = user.metadata.lastSignInTime;
        final isRecent = lastSignIn != null &&
            DateTime.now().difference(lastSignIn).inMinutes < 5;
        if (!isRecent) {
          throw 'requires-recent-login';
        }
      }
    }

    try {
      // 1. Delete all transactions (subcollection)
      debugPrint('🗑️ DELETE: Deleting all transactions...');
      await _deleteSubcollection(
        _firestore.collection('users').doc(uid).collection('transactions'),
      );
      debugPrint('✅ DELETE: Transactions deleted');

      // 2. Delete all categories (subcollection)
      debugPrint('🗑️ DELETE: Deleting all categories...');
      await _deleteSubcollection(
        _firestore.collection('users').doc(uid).collection('categories'),
      );
      debugPrint('✅ DELETE: Categories deleted');

      // 3. Delete all debts (subcollection)
      debugPrint('🗑️ DELETE: Deleting all debts...');
      await _deleteSubcollection(
        _firestore.collection('users').doc(uid).collection('debts'),
      );
      debugPrint('✅ DELETE: Debts deleted');

      // 4. Delete user document
      debugPrint('🗑️ DELETE: Deleting user document...');
      await _firestore.collection('users').doc(uid).delete();
      debugPrint('✅ DELETE: User document deleted');

      // 5. Delete Firebase Auth account (MUST be done while user is signed in)
      try {
        await user.delete();
        debugPrint('✅ DELETE: Firebase Auth account deleted');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          debugPrint('ℹ️ User was already removed from Firebase Auth');
        } else if (e.code == 'requires-recent-login') {
          throw 'requires-recent-login';
        } else {
          throw _handleAuthException(e);
        }
      }

      // 6. Sign out from Google if applicable (AFTER user.delete)
      try {
        if (await _googleSignIn.isSignedIn()) {
          await _googleSignIn.signOut();
        }
      } catch (e) {
        debugPrint('⚠️ Google sign out error during account deletion: $e');
      }

      // 7. Clear SharedPreferences & UID-scoped drafts/import state
      final prefs = await SharedPreferences.getInstance();
      await NotificationService.clearUserLocalQueue(prefs);
      await prefs.clear();
      debugPrint('✅ DELETE: SharedPreferences cleared');

      // 8. Reset repositories & purge deleted user's local drafts/import/budget state
      await DraftService.clearAllForUid(uid);
      await CommitService.clearAllStateForUid(uid, prefs: prefs);
      await ImportLimitsService.instance.clearAllStateForUid(uid);
      await TransactionRepository.instance.clearAllStateForUid(uid);
      await TransactionRepository.instance.reset();
      await UserProfileRepository.instance.reset();
      await DebtService.instance.reset();
      await AppInitHelper.dispose();
      debugPrint('✅ DELETE: App state disposed');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        throw 'requires-recent-login';
      }
      throw _handleAuthException(e);
    } catch (e) {
      if (e == 'requires-recent-login') rethrow;
      debugPrint('❌ DELETE Error: $e');
      throw 'Failed to delete account. Please try again.';
    }
  }

  /// Re-authenticate user before sensitive operations like account deletion.
  /// Returns true if re-authentication succeeded.
  /// When [allowInteractive] is false, only silent re-authentication is performed.
  Future<bool> reauthenticate({
    String? email,
    String? password,
    bool allowInteractive = true,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Check if user signed in with Google
      final providers = user.providerData.map((p) => p.providerId).toList();

      if (providers.contains('google.com')) {
        // 1. Silent re-auth attempt (no UI shown)
        try {
          final googleUser = await _googleSignIn.signInSilently();
          if (googleUser != null) {
            final googleAuth = await googleUser.authentication;
            if (googleAuth.idToken != null || googleAuth.accessToken != null) {
              final credential = GoogleAuthProvider.credential(
                accessToken: googleAuth.accessToken,
                idToken: googleAuth.idToken,
              );
              await user.reauthenticateWithCredential(credential);
              debugPrint('✅ Silent Google re-authentication succeeded');
              return true;
            }
          }
        } catch (e) {
          debugPrint('⚠️ Silent Google re-auth failed: $e');
        }

        // If interactive prompt is not allowed, stop here
        if (!allowInteractive) return false;

        // 2. Interactive Google sign-in
        final googleUser = await _googleSignIn.signIn();
        if (googleUser == null) {
          debugPrint('ℹ️ User cancelled Google sign-in picker');
          return false;
        }

        final googleAuth = await googleUser.authentication;
        if (googleAuth.idToken == null && googleAuth.accessToken == null) {
          throw 'Failed to obtain Google authentication tokens.';
        }

        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        await user.reauthenticateWithCredential(credential);
        debugPrint('✅ Interactive Google re-authentication succeeded');
        return true;
      } else if (providers.contains('password') && email != null && password != null) {
        // Re-auth with email/password
        final credential = EmailAuthProvider.credential(
          email: email,
          password: password,
        );
        await user.reauthenticateWithCredential(credential);
        return true;
      } else if (user.isAnonymous) {
        // Anonymous users don't need re-auth
        return true;
      }

      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-mismatch') {
        throw 'The selected Google account does not match your current Buddy account (${_auth.currentUser?.email}).';
      }
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ Re-auth Error: $e');
      if (e is String) rethrow;
      return false;
    }
  }

  // Convert guest account to permanent account using Email/Password
  Future<UserCredential?> convertGuestToEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null || !user.isAnonymous) {
        throw 'No guest account found';
      }

      // Create credential
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      // Link credential to anonymous account
      final userCredential = await user.linkWithCredential(credential);

      // Update display name
      await userCredential.user?.updateDisplayName(name);

      // Update Firestore
      await _firestore.collection('users').doc(user.uid).set({
        'name': name,
        'email': email,
        'isGuest': false,
        'convertedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // Update SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', name);
      await prefs.setString('email', email);
      await prefs.setBool('isGuest', false);
      await prefs.setBool('is_logged_in', true);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use' || e.code == 'credential-already-in-use') {
        throw AccountExistsException(email: email);
      }
      throw _handleAuthException(e);
    } catch (e) {
      if (e is AccountExistsException) rethrow;
      throw 'Failed to convert guest account. Please try again.';
    }
  }

  // Convert guest account to permanent account using Google
  Future<UserCredential?> convertGuestToGoogle() async {
    try {
      final user = _auth.currentUser;
      if (user == null || !user.isAnonymous) {
        throw 'No guest account found';
      }

      try {
        await _googleSignIn.signOut();
      } catch (_) {}

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      if (googleAuth.accessToken == null && googleAuth.idToken == null) {
        throw 'Failed to obtain Google authentication tokens.';
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      try {
        final userCredential = await user.linkWithCredential(credential);

        final name = userCredential.user?.displayName ?? googleUser.displayName ?? 'User';
        final email = userCredential.user?.email ?? googleUser.email;
        final photoUrl = userCredential.user?.photoURL ?? googleUser.photoUrl;

        await _firestore.collection('users').doc(user.uid).set({
          'name': name,
          'email': email,
          'photoURL': photoUrl,
          'isGuest': false,
          'convertedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('name', name);
        if (email.isNotEmpty) await prefs.setString('email', email);
        await prefs.setBool('isGuest', false);
        await prefs.setBool('is_logged_in', true);

        return userCredential;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'credential-already-in-use' ||
            e.code == 'email-already-in-use') {
          throw AccountExistsException(
            email: googleUser.email,
            credential: credential,
          );
        }
        throw _handleAuthException(e);
      }
    } on AccountExistsException {
      rethrow;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ Google Link Error: $e');
      throw 'Failed to link Google account. Please try again.';
    }
  }

  // Sign in to existing account and merge all guest data
  Future<UserCredential> signInAndMergeGuestWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final guestUser = _auth.currentUser;
      if (guestUser == null) throw 'No user is currently active';
      final guestUid = guestUser.uid;

      // 1. Fetch guest data while authenticated as guestUid
      final guestData = await _fetchGuestData(guestUid);

      // 2. Sign in to target account (token switches to targetUid)
      final targetCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final targetUid = targetCredential.user!.uid;

      // 3. Write guest data into targetUid collections
      await _writeGuestDataToTarget(targetUid, guestData);

      // 4. Update local SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isGuest', false);
      await prefs.setBool('is_logged_in', true);
      await prefs.setString('userId', targetUid);
      final targetName =
          targetCredential.user?.displayName ?? prefs.getString('name') ?? 'User';
      await prefs.setString('name', targetName);
      await prefs.setString('email', email);

      // 5. Reset old guest session caches & reinitialize app data for target user
      await TransactionRepository.instance.reset();
      await UserProfileRepository.instance.reset();
      await DebtService.instance.reset();
      await DraftService.resetSession();
      await CommitService.resetSession();
      ImportLimitsService.instance.resetSession();
      await AppInitHelper.reinitializeForUser();

      return targetCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ SignIn & Merge Error: $e');
      throw 'Failed to sign in and merge data. Please try again.';
    }
  }

  // Sign in to existing Google account and merge all guest data
  Future<UserCredential> signInAndMergeGuestWithGoogle(
    AuthCredential credential,
  ) async {
    try {
      final guestUser = _auth.currentUser;
      if (guestUser == null) throw 'No user is currently active';
      final guestUid = guestUser.uid;

      // 1. Fetch guest data while authenticated as guestUid
      final guestData = await _fetchGuestData(guestUid);

      // 2. Sign in with Google credential (switches to targetUid)
      final targetCredential = await _auth.signInWithCredential(credential);
      final targetUid = targetCredential.user!.uid;

      // 3. Write guest data into targetUid collections
      await _writeGuestDataToTarget(targetUid, guestData);

      // 4. Update SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isGuest', false);
      await prefs.setBool('is_logged_in', true);
      await prefs.setString('userId', targetUid);
      final targetName = targetCredential.user?.displayName ?? 'User';
      await prefs.setString('name', targetName);
      if (targetCredential.user?.email != null) {
        await prefs.setString('email', targetCredential.user!.email!);
      }

      // 5. Reset old guest session caches & reinitialize app data
      await TransactionRepository.instance.reset();
      await UserProfileRepository.instance.reset();
      await DebtService.instance.reset();
      await DraftService.resetSession();
      await CommitService.resetSession();
      ImportLimitsService.instance.resetSession();
      await AppInitHelper.reinitializeForUser();

      return targetCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      debugPrint('❌ Google SignIn & Merge Error: $e');
      throw 'Failed to sign in and merge data. Please try again.';
    }
  }

  Future<Map<String, List<Map<String, dynamic>>>> _fetchGuestData(
    String guestUid,
  ) async {
    final Map<String, List<Map<String, dynamic>>> data = {
      'transactions': [],
      'debts': [],
      'categories': [],
    };

    try {
      final txnSnap = await _firestore
          .collection('users')
          .doc(guestUid)
          .collection('transactions')
          .get();
      for (final doc in txnSnap.docs) {
        final d = Map<String, dynamic>.from(doc.data());
        d['id'] = doc.id;
        data['transactions']!.add(d);
      }

      final debtSnap = await _firestore
          .collection('users')
          .doc(guestUid)
          .collection('debts')
          .get();
      for (final doc in debtSnap.docs) {
        final d = Map<String, dynamic>.from(doc.data());
        d['id'] = doc.id;
        data['debts']!.add(d);
      }

      final catSnap = await _firestore
          .collection('users')
          .doc(guestUid)
          .collection('categories')
          .get();
      for (final doc in catSnap.docs) {
        final d = Map<String, dynamic>.from(doc.data());
        d['id'] = doc.id;
        data['categories']!.add(d);
      }
    } catch (e) {
      debugPrint('⚠️ Error fetching guest data: $e');
    }

    return data;
  }

  Future<void> _writeGuestDataToTarget(
    String targetUid,
    Map<String, List<Map<String, dynamic>>> guestData,
  ) async {
    try {
      var batch = _firestore.batch();
      int count = 0;

      // Transactions
      final txns = guestData['transactions'] ?? [];
      for (final txn in txns) {
        final docRef = _firestore
            .collection('users')
            .doc(targetUid)
            .collection('transactions')
            .doc();
        txn['userId'] = targetUid;
        txn['id'] = docRef.id;
        batch.set(docRef, txn, SetOptions(merge: true));
        count++;
        if (count >= 400) {
          await batch.commit();
          batch = _firestore.batch();
          count = 0;
        }
      }

      // Debts
      final debts = guestData['debts'] ?? [];
      for (final debt in debts) {
        final docRef = _firestore
            .collection('users')
            .doc(targetUid)
            .collection('debts')
            .doc();
        debt['userId'] = targetUid;
        debt['id'] = docRef.id;
        batch.set(docRef, debt, SetOptions(merge: true));
        count++;
        if (count >= 400) {
          await batch.commit();
          batch = _firestore.batch();
          count = 0;
        }
      }

      // Categories
      final categories = guestData['categories'] ?? [];
      for (final cat in categories) {
        final docRef = _firestore
            .collection('users')
            .doc(targetUid)
            .collection('categories')
            .doc(cat['id'] ?? cat['name']);
        cat['userId'] = targetUid;
        batch.set(docRef, cat, SetOptions(merge: true));
        count++;
        if (count >= 400) {
          await batch.commit();
          batch = _firestore.batch();
          count = 0;
        }
      }

      if (count > 0) {
        await batch.commit();
      }
      debugPrint('✅ Successfully merged guest data into target user: $targetUid');
    } catch (e) {
      debugPrint('❌ Error merging guest data into target: $e');
    }
  }

  // Handle Firebase Auth exceptions
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}
