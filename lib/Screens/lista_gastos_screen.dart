import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ListaGastosScreen extends StatelessWidget {
  const ListaGastosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Mis Gastos")),
      body: user == null
          ? const Center(child: Text("No hay usuario"))
          : StreamBuilder(
              stream: FirebaseDatabase.instance
                  .ref("gastos/${user.uid}")
                  .onValue,
              builder: (context, snapshot) {
                if (!snapshot.hasData ||
                    snapshot.data!.snapshot.value == null) {
                  return const Center(child: Text("No hay gastos"));
                }

                final Map data =
                    snapshot.data!.snapshot.value as Map;

                final gastos = data.entries.toList();

                return ListView.builder(
                  itemCount: gastos.length,
                  itemBuilder: (context, index) {
                    final item = gastos[index].value;
                    return ListTile(
                      title: Text(item["titulo"]),
                      subtitle: Text("Monto: \$${item["monto"]}"),
                    );
                  },
                );
              },
            ),
    );
  }
}
