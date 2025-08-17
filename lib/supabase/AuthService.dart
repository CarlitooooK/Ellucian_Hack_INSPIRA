
import 'databaseservice.dart';

class AuthService {
  static AuthService? _instance;
  final DatabaseService _dbService = DatabaseService.instance;

  AuthService._internal();

  static AuthService get instance {
    _instance ??= AuthService._internal();
    return _instance!;
  }

  // Registrar usuario con validaciones adicionales
  Future<AuthResult> register({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      // Validaciones adicionales
      final validationResult = _validateRegistrationData(
        fullName: fullName,
        username: username,
        email: email,
        password: password,
      );

      if (!validationResult.isValid) {
        return AuthResult(
          success: false,
          message: validationResult.message,
        );
      }

      // Intentar registrar en la base de datos
      final result = await _dbService.registerUser(
        fullName: fullName,
        username: username,
        email: email,
        password: password,
      );

      return AuthResult(
        success: result['success'],
        message: result['message'],
        userData: result['user'],
      );
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'Error de conexión. Verifica tu internet e inténtalo de nuevo.',
      );
    }
  }

  // Validar datos de registro
  ValidationResult _validateRegistrationData({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) {
    // Validar nombre completo
    if (fullName.trim().isEmpty) {
      return ValidationResult(false, 'El nombre completo es requerido');
    }
    if (fullName.trim().split(' ').length < 2) {
      return ValidationResult(false, 'Ingresa tu nombre y apellido');
    }

    // Validar username
    if (username.trim().isEmpty) {
      return ValidationResult(false, 'El nombre de usuario es requerido');
    }
    if (username.length < 3) {
      return ValidationResult(false, 'El nombre de usuario debe tener al menos 3 caracteres');
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(username)) {
      return ValidationResult(false, 'Solo letras, números y guiones bajos en el username');
    }

    // Validar email
    if (email.trim().isEmpty) {
      return ValidationResult(false, 'El email es requerido');
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return ValidationResult(false, 'Formato de email inválido');
    }

    // Validar contraseña
    if (password.isEmpty) {
      return ValidationResult(false, 'La contraseña es requerida');
    }
    if (password.length < 6) {
      return ValidationResult(false, 'La contraseña debe tener al menos 6 caracteres');
    }

    return ValidationResult(true, 'Datos válidos');
  }

  // Inicializar servicio de base de datos
  Future<bool> initialize() async {
    try {
      if (!_dbService.isConnected) {
        await _dbService.connect();
        await _dbService.createUsersTableIfNotExists();
      }
      return true;
    } catch (e) {
      print('Error inicializando AuthService: $e');
      return false;
    }
  }

  // Cerrar conexiones
  Future<void> dispose() async {
    await _dbService.close();
  }
}

// Clase para resultado de autenticación
class AuthResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? userData;

  AuthResult({
    required this.success,
    required this.message,
    this.userData,
  });
}

// Clase para resultado de validación
class ValidationResult {
  final bool isValid;
  final String message;

  ValidationResult(this.isValid, this.message);
}