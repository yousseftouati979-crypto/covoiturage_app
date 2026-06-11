import 'package:flutter/material.dart';

class DriverPage extends StatefulWidget {
  const DriverPage({super.key});

  @override
  State<DriverPage> createState() => _DriverPageState();
}

class _DriverPageState extends State<DriverPage> {
  final List<String> wilayas = [
    "Tunis",
    "Ariana",
    "Ben Arous",
    "Manouba",
    "Nabeul",
    "Zaghouan",
    "Bizerte",
    "Béja",
    "Jendouba",
    "Le Kef",
    "Siliana",
    "Sousse",
    "Monastir",
    "Mahdia",
    "Sfax",
    "Kairouan",
    "Kasserine",
    "Sidi Bouzid",
    "Gabès",
    "Medenine",
    "Tataouine",
    "Gafsa",
    "Tozeur",
    "Kebili"
  ];

  String? depart;
  String? destination;

  final TextEditingController heureController =
      TextEditingController();

  final TextEditingController prixController =
      TextEditingController();

  final TextEditingController placesController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conducteur"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            DropdownButtonFormField<String>(
              value: depart,
              decoration: const InputDecoration(
                labelText: "Départ",
                border: OutlineInputBorder(),
              ),
              items: wilayas.map((wilaya) {
                return DropdownMenuItem(
                  value: wilaya,
                  child: Text(wilaya),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  depart = value;

                  if (depart == destination) {
                    destination = null;
                  }
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: destination,
              decoration: const InputDecoration(
                labelText: "Destination",
                border: OutlineInputBorder(),
              ),
              items: wilayas
                  .where((wilaya) => wilaya != depart)
                  .map((wilaya) {
                return DropdownMenuItem(
                  value: wilaya,
                  child: Text(wilaya),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  destination = value;
                });
              },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: heureController,
              decoration: const InputDecoration(
                labelText: "Heure (ex: 14:30)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: prixController,
              decoration: const InputDecoration(
                labelText: "Prix (DT)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: placesController,
              decoration: const InputDecoration(
                labelText: "Nombre de places",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {

                  if (depart == null ||
                      destination == null ||
                      heureController.text.isEmpty ||
                      prixController.text.isEmpty ||
                      placesController.text.isEmpty) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Veuillez remplir tous les champs",
                        ),
                      ),
                    );

                    return;
                  }

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Trajet publié !",
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Publier le trajet",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}