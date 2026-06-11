import 'package:flutter/material.dart';
import 'home_selection_page.dart';
void main() {
  runApp(const CovoiturageApp());
}

class CovoiturageApp extends StatelessWidget {
  const CovoiturageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Covoiturage',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeSelectionPage(),
    );
  }
}
class Trip {
  final String depart;
  final String destination;
  final String heure;
  final String prix;

  Trip({
    required this.depart,
    required this.destination,
    required this.heure,
    required this.prix,
  });
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
  DateTime? selectedDate;
  final List<Trip> trips = [
  Trip(
    depart: "Tunis",
    destination: "Sousse",
    heure: "08:00",
    prix: "25 DT",
  ),
  Trip(
    depart: "Sfax",
    destination: "Tunis",
    heure: "14:30",
    prix: "35 DT",
  ),
  Trip(
    depart: "Nabeul",
    destination: "Monastir",
    heure: "10:15",
    prix: "20 DT",
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Covoiturage"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
  onPressed: () {
    setState(() {
      trips.add(
        Trip(
          depart: "Sousse",
          destination: "Sfax",
          heure: "16:00",
          prix: "30 DT",
        ),
      );
    });
  },
  child: const Icon(Icons.add),
),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Trouver un trajet",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // DEPART
            DropdownButtonFormField<String>(
              value: depart,
              decoration: const InputDecoration(
                labelText: "Départ",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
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

            // DESTINATION
            DropdownButtonFormField<String>(
              value: destination,
              decoration: const InputDecoration(
                labelText: "Destination",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.flag),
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

            // DATE
            InkWell(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );

                if (pickedDate != null) {
                  setState(() {
                    selectedDate = pickedDate;
                  });
                }
              },

              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(5),
                ),

                child: Row(
                  children: [

                    const Icon(Icons.calendar_month),

                    const SizedBox(width: 10),

                    Text(
                      selectedDate == null
                          ? "Choisir une date"
                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 35),

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {

                  if (depart == null ||
                      destination == null ||
                      selectedDate == null) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Veuillez remplir tous les champs",
                        ),
                      ),
                    );

                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "$depart → $destination",
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Rechercher",
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Trajets populaires",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

          ...trips.map(
            (trip) => trajetCard(
             trip.depart,
            trip.destination,
            trip.heure,
            trip.prix,
        ),
      ), 
          ],
        ),
      ),
    );
  }

  Widget trajetCard(
    String depart,
    String destination,
    String heure,
    String prix,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),

      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  "$depart → $destination",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text("Départ: $heure"),
              ],
            ),

            Text(
              prix,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}