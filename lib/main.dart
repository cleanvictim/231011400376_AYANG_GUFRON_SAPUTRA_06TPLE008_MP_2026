import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WorkshopPage());
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshopList = [
    {
      "judul": "Workshop Flutter",
      "tanggal": "10 Mei 2026",
      "lokasi": "Lab Komputer A",
      "kuota": "30 Peserta",
    },
    {
      "judul": "UI/UX Design Seminar",
      "tanggal": "15 Mei 2026",
      "lokasi": "Aula Kampus",
      "kuota": "50 Peserta",
    },
    {
      "judul": "AI for Beginner",
      "tanggal": "20 Mei 2026",
      "lokasi": "Gedung B",
      "kuota": "40 Peserta",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Kampus"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Cari workshop...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: workshopList.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    margin: EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            workshopList[index]['judul']!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text("Tanggal: ${workshopList[index]['tanggal']}"),
                          Text("Lokasi: ${workshopList[index]['lokasi']}"),
                          Text("Kuota: ${workshopList[index]['kuota']}"),

                          SizedBox(height: 12),

                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Text("Daftar"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
