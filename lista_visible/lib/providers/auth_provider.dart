import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

// Escucha cambios de sesión y actualizaciones del perfil (displayName)
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(firebaseAuthProvider).userChanges();
});

class AuthController extends Notifier<bool> {
  @override
  bool build() => false; // true = cargando

  FirebaseAuth get _auth => ref.read(firebaseAuthProvider);

  Future<String?> login(String email, String password) async {
    state = true;
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _mapError(e.code);
    } catch (_) {
      return 'Ocurrió un error inesperado al iniciar sesión.';
    } finally {
      state = false;
    }
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    state = true;
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(name);
      await credential.user?.reload();
      return null;
    } on FirebaseAuthException catch (e) {
      return _mapError(e.code);
    } catch (_) {
      return 'Ocurrió un error inesperado al registrar la cuenta.';
    } finally {
      state = false;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _mapError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'El formato del email no es válido.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email o contraseña incorrectos.';
      case 'email-already-in-use':
        return 'Ese email ya está registrado.';
      case 'weak-password':
        return 'La contraseña es demasiado débil (mínimo 6 caracteres).';
      case 'too-many-requests':
        return 'Demasiados intentos. Probá de nuevo más tarde.';
      default:
        return 'Error de autenticación ($code).';
    }
  }
}

final authControllerProvider = NotifierProvider<AuthController, bool>(
  AuthController.new,
);