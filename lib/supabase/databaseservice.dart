import 'package:postgres/postgres.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DatabaseService {
  static DatabaseService? _instance;
  PostgreSQLConnection? _connection;

  DatabaseService._internal();

  static DatabaseService get instance {
    _instance ??= DatabaseService._internal();
    return _instance!;
  }

  // Conectar a la base de datos
  Future<void> connect() async {
    try {
      final host = dotenv.env['POSTGRES_HOST'];
      final port = dotenv.env['POSTGRES_PORT'];
      final database = dotenv.env['POSTGRES_DB'];
      final username = dotenv.env['POSTGRES_USER'];
      final password = dotenv.env['POSTGRES_PASSWORD'];

      // Validar que todas las variables estén disponibles
      if (host == null || port == null || database == null ||
          username == null || password == null) {
        throw Exception('Variables de entorno faltantes en .env');
      }

      print('Intentando conectar a: $host:$port');

      _connection = PostgreSQLConnection(
        host,
        int.parse(port),
        database,
        username: username,
        password: password,
        useSSL: true,
        timeoutInSeconds: 30,
      );

      await _connection!.open();
      print('Conectado a PostgreSQL exitosamente');
    } catch (e) {
      print('Error conectando a PostgreSQL: $e');
      _connection = null;
      rethrow;
    }
  }

  // Crear tabla de usuarios si no existe
  Future<void> createUsersTableIfNotExists() async {
    try {
      if (_connection == null || _connection!.isClosed) {
        await connect();
      }

      await _connection!.execute('''
        CREATE TABLE IF NOT EXISTS users (
          id SERIAL PRIMARY KEY,
          full_name VARCHAR(255) NOT NULL,
          username VARCHAR(50) UNIQUE NOT NULL,
          email VARCHAR(255) UNIQUE NOT NULL,
          password_hash VARCHAR(255) NOT NULL,
          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
          updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
      ''');
      print('Tabla users verificada/creada exitosamente');
    } catch (e) {
      print('Error creando tabla users: $e');
      rethrow;
    }
  }

  // Encriptar contraseña
  String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Verificar si username ya existe
  Future<bool> usernameExists(String username) async {
    try {
      if (_connection == null || _connection!.isClosed) {
        await connect();
      }

      final result = await _connection!.query(
        'SELECT COUNT(*) FROM users WHERE username = @username',
        substitutionValues: {'username': username.toLowerCase()},
      );

      final count = result.first.first as int;
      return count > 0;
    } catch (e) {
      print('Error verificando username: $e');
      return false;
    }
  }

  // Verificar si email ya existe
  Future<bool> emailExists(String email) async {
    try {
      if (_connection == null || _connection!.isClosed) {
        await connect();
      }

      final result = await _connection!.query(
        'SELECT COUNT(*) FROM users WHERE email = @email',
        substitutionValues: {'email': email.toLowerCase()},
      );

      final count = result.first.first as int;
      return count > 0;
    } catch (e) {
      print('Error verificando email: $e');
      return false;
    }
  }

  // Registrar nuevo usuario
  Future<Map<String, dynamic>> registerUser({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      // Verificar conexión
      if (_connection == null || _connection!.isClosed) {
        await connect();
        await createUsersTableIfNotExists();
      }

      // Verificar si username ya existe
      if (await usernameExists(username)) {
        return {
          'success': false,
          'message': 'El nombre de usuario ya está en uso',
        };
      }

      // Verificar si email ya existe
      if (await emailExists(email)) {
        return {
          'success': false,
          'message': 'El correo electrónico ya está registrado',
        };
      }

      // Encriptar contraseña
      final hashedPassword = _hashPassword(password);

      // Insertar usuario
      final result = await _connection!.query(
        '''
        INSERT INTO users (full_name, username, email, password_hash)
        VALUES (@full_name, @username, @email, @password_hash)
        RETURNING id, full_name, username, email, created_at
        ''',
        substitutionValues: {
          'full_name': fullName.trim(),
          'username': username.toLowerCase().trim(),
          'email': email.toLowerCase().trim(),
          'password_hash': hashedPassword,
        },
      );

      if (result.isNotEmpty) {
        final row = result.first;
        return {
          'success': true,
          'message': 'Usuario registrado exitosamente',
          'user': {
            'id': row[0],
            'fullName': row[1],
            'username': row[2],
            'email': row[3],
            'createdAt': row[4],
          },
        };
      } else {
        return {
          'success': false,
          'message': 'Error al registrar usuario',
        };
      }
    } catch (e) {
      print('Error registrando usuario: $e');

      // Manejar errores específicos
      String errorMessage = 'Error interno del servidor';
      if (e.toString().contains('duplicate key')) {
        errorMessage = 'El usuario o email ya existe';
      } else if (e.toString().contains('connection')) {
        errorMessage = 'Error de conexión con la base de datos';
      }

      return {
        'success': false,
        'message': errorMessage,
      };
    }
  }

  // Cerrar conexión
  Future<void> close() async {
    if (_connection != null && !_connection!.isClosed) {
      await _connection!.close();
    }
    _connection = null;
  }

  // Verificar estado de conexión
  bool get isConnected => _connection != null && !_connection!.isClosed;
}