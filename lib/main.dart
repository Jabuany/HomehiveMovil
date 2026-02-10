import 'package:flutter/material.dart';
import 'package:homehive/inquilino/favoritos.dart';
import 'package:homehive/main/chat.dart';
import 'package:homehive/main/mainPage.dart';
import 'package:homehive/main/vermas.dart';
// Asegúrate de que esta ruta coincida con tu estructura de carpetas real
import 'package:homehive/views/notificaciones_solicitudes.dart'; 
import 'theme/tema.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: MiTema.temaApp(context),
      title: 'HomeHive',
      home: const Login(),
      routes: {
        '/login': (context) => const Login(),
        '/inicio': (context) => const MainPage(),
        '/favoritos': (context) => const Favorite(),
        '/vermas': (context) => const VerMas(),
        '/chat': (context) => const Chat(),
        // Registramos la ruta para el propietario
        '/notificaciones': (context) => const NotificacionesSolicitudes(),
      },
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _ingresar() {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String mensaje = '';

    if (email == "inquilino" && password == "inquilino123") {
      mensaje = 'Bienvenido Inquilino';
      _navegarA('/inicio', mensaje);
    } 
    // Lógica para enviar al propietario a su vista específica
    else if (email == "propietario" && password == "propietario123") {
      mensaje = 'Bienvenido Propietario - Gestión de Solicitudes';
      _navegarA('/notificaciones', mensaje); 
    } 
    else {
      _mostrarError('Usuario y/o contraseña incorrectos');
    }
  }

  void _navegarA(String ruta, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje), 
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
    Navigator.of(context).pushReplacementNamed(ruta);
  }

  void _mostrarError(String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'HomeHive',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _columna(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _columna() {
    return Card(
      color: MiTema.cart,
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Text(
              'Inicia Sesión',
              style: TextStyle(
                color: MiTema.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            _buildInputField('Correo o Usuario', _emailController, false),
            const SizedBox(height: 20),
            _buildInputField('Contraseña', _passwordController, true),
            const SizedBox(height: 15),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '¿Olvidaste tu contraseña?  ',
                style: TextStyle(color: MiTema.azulPrincipal, fontSize: 14),
              ),
            ),
            const SizedBox(height: 30),
            _botoniniciosesion(),
            const SizedBox(height: 30),
            Text(
              '¿No tienes una cuenta?',
              style: TextStyle(color: MiTema.textamarillo, fontSize: 18),
            ),
            Text(
              'Regístrate aquí',
              style: TextStyle(color: MiTema.azulPrincipal, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller, bool isPassword) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.80,
      decoration: BoxDecoration(
        color: MiTema.bggris,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: MiTema.border),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          border: InputBorder.none,
          labelStyle: TextStyle(color: MiTema.textamarillo),
        ),
      ),
    );
  }

  Widget _botoniniciosesion() {
    return ElevatedButton(
      onPressed: _ingresar,
      style: ElevatedButton.styleFrom(
        backgroundColor: MiTema.azulPrincipal,
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: const Text(
        'Iniciar Sesión',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}