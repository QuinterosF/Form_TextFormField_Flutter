import 'package:flutter/material.dart';
import 'package:forms_app/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userController = TextEditingController();
  final pswController = TextEditingController();

  String user = "", psw = "";

  bool ocultarPsw = true;

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(30),
        child: Form(
          key: formKey,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Usuario"),
                  prefixIcon: Icon(Icons.person),
                ),

                keyboardType: TextInputType.emailAddress,

                controller: userController,

                validator: (value) {
                  if (value!.isEmpty) return "Campo requerido";

                  return null;
                },
              ),
              SizedBox(height: 20),

              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Contraseña"),
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        ocultarPsw = !ocultarPsw;
                      });
                    },
                    icon: Icon(Icons.remove_red_eye),
                  ),
                ),

                keyboardType: TextInputType.number,

                controller: pswController,

                obscureText: ocultarPsw,

                validator: (value) {
                  if (value!.isEmpty) return "Campo requerido";

                  if (value.length < 6) return "Mínimo 6 caracteres";

                  return null;
                },
              ),
              SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    user = userController.text;
                    psw = pswController.text;

                    debugPrint("Inicio de sesion exitoso!");
                    debugPrint("Usuario: $user");
                    debugPrint("Contraseña: $psw");

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(user: user),
                      ),
                    );

                    return;
                  }
                  debugPrint("Algo salió mal");
                },
                child: Text("Ingresar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
