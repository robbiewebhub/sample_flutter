import 'dart:developer';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:voca_voca/core/constants/api_url.dart';

class GoogleService {
  final _googleSignIn = GoogleSignIn.instance;
  bool _isGoogleSignInInitialized = false;
  final scopes = ['email'];

  GoogleService() {
    _initializeGoogleSignIn();
  }

  Future<void> _initializeGoogleSignIn() async {
    try {
      await _googleSignIn.signOut();
      await _googleSignIn.initialize(
        serverClientId: ApiConstants.googleClientId,
      );
      _isGoogleSignInInitialized = true;
    } catch (e) {
      log('Failed to initialize Google Sign-In: $e');
    }
  }

  Future<void> _ensureGoogleSignInInitialized() async {
    if (!_isGoogleSignInInitialized) {
      await _initializeGoogleSignIn();
    }
  }

  Future<GoogleSignInAccount?> signInWithGoogle() async {
    await _ensureGoogleSignInInitialized();

    try {
      final GoogleSignInAccount account = await _googleSignIn.authenticate(
        scopeHint: scopes,
      );
      return account;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        log('Google Sign-In cancelled by user');
        return null;
      }
      rethrow;
    } catch (error) {
      log('Unexpected Google Sign-In error: $error');
      rethrow;
    }
  }

  GoogleSignInAuthentication getAuthTokens(GoogleSignInAccount account) {
    return account.authentication;
  }

  Future<String?> getAccessTokenForScopes() async {
    await _ensureGoogleSignInInitialized();
    try {
      final authClient = _googleSignIn.authorizationClient;
      var authorization = await authClient.authorizationForScopes(scopes);
      authorization ??= await authClient.authorizeScopes(scopes);
      return authorization.accessToken;
    } catch (error) {
      log('Failed to get access token for scopes: $error');
      return null;
    }
  }
}
