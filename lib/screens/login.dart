import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'inicio.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final usuarioCtrl = TextEditingController();
  final claveCtrl = TextEditingController();
  bool _cargando = false;

  Future<void> _iniciarSesion() async {
    String usuario = usuarioCtrl.text.trim();
    String clave = claveCtrl.text.trim();

    if (usuario.isEmpty || clave.isEmpty) {
      _mostrarSnackbar('Por favor ingrese usuario y contraseña');
      return;
    }

    setState(() => _cargando = true);

    bool esValido = await DatabaseHelper().validarUsuario(usuario, clave);

    setState(() => _cargando = false);

    if (esValido) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Inicio(usuario: usuario)),
      );
    } else {
      _mostrarSnackbar('Usuario o contraseña incorrectos');
    }
  }

  void _mostrarSnackbar(String mensaje) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inicio de Sesión')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usuarioCtrl,
              decoration: InputDecoration(
                labelText: 'Usuario',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: claveCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            _cargando
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _iniciarSesion,
                    child: Text('Ingresar'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 45),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
