import 'package:flutter/material.dart';
import 'password.dart';

class EditarPerfil extends StatelessWidget {
  EditarPerfil({Key? key}) : super(key: key);

  final TextEditingController usuarioController =
      TextEditingController(text: "Usuario");

  final TextEditingController descripcionController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Editar Perfil"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.edit),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: usuarioController,
              decoration: const InputDecoration(
                labelText: "Nombre de Usuario",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descripcionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Descripción",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Password()),
                );
              },
              child: const Text("Cambiar Contraseña"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: () {
                Navigator.pop(context); // Regresa a Perfil
              },
              child: const Text("Confirmar Cambios"),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.gamepad),
                Icon(Icons.dashboard),
                Icon(Icons.person),
              ],
            )
          ],
        ),
      ),
    );
  }
}