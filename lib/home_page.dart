import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<({int nilai, DateTime tanggal})> listNilai = [
    (nilai: 110, tanggal: DateTime(2023, 1, 11)),
    (nilai: 120, tanggal: DateTime(2022, 10, 21)),
    (nilai: 130, tanggal: DateTime(2022, 11, 13)),
    (nilai: 110, tanggal: DateTime(2024, 3, 21)),
    (nilai: 120, tanggal: DateTime(2021, 2, 11)),
    (nilai: 110, tanggal: DateTime(2022, 4, 10)),
    (nilai: 110, tanggal: DateTime(2023, 1, 11)),
    (nilai: 120, tanggal: DateTime(2022, 10, 21)),
    (nilai: 130, tanggal: DateTime(2022, 11, 13)),
    (nilai: 110, tanggal: DateTime(2024, 3, 21)),
    (nilai: 120, tanggal: DateTime(2021, 2, 11)),
    (nilai: 110, tanggal: DateTime(2022, 4, 10)),
    (nilai: 110, tanggal: DateTime(2023, 1, 11)),
    (nilai: 120, tanggal: DateTime(2022, 10, 21)),
    (nilai: 130, tanggal: DateTime(2022, 11, 13)),
    (nilai: 110, tanggal: DateTime(2024, 3, 21)),
    (nilai: 120, tanggal: DateTime(2021, 2, 11)),
    (nilai: 110, tanggal: DateTime(2022, 4, 10)),
    (nilai: 110, tanggal: DateTime(2023, 1, 11)),
    (nilai: 120, tanggal: DateTime(2022, 10, 21)),
    (nilai: 130, tanggal: DateTime(2022, 11, 13)),
    (nilai: 110, tanggal: DateTime(2024, 3, 21)),
    (nilai: 120, tanggal: DateTime(2021, 2, 11)),
    (nilai: 110, tanggal: DateTime(2022, 4, 10)),
    (nilai: 110, tanggal: DateTime(2023, 1, 11)),
    (nilai: 120, tanggal: DateTime(2022, 10, 21)),
    (nilai: 130, tanggal: DateTime(2022, 11, 13)),
    (nilai: 110, tanggal: DateTime(2024, 3, 21)),
    (nilai: 120, tanggal: DateTime(2021, 2, 11)),
    (nilai: 110, tanggal: DateTime(2022, 4, 10)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8, top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Welcome",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                Text(
                  "Stevan Andreas - 103082430002",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
        title: CircleAvatar(backgroundColor: Colors.blue),
      ),
      body: Center(
        child: Column(
          children: [
            heroCard(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Riwayat Tes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: listNilai.length,
                itemBuilder: (context, index) {
                  final item = listNilai[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Tanggal Tes:"),
                            Text(
                              "${item.tanggal.day}/${item.tanggal.month}/${item.tanggal.year}",
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text("Nilai:"), Text("${item.nilai}")],
                        ),
                        Divider(color: Colors.grey),
                      ],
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

  Widget heroCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue,
            Colors.lightBlue,
            Colors.deepPurple,
            Colors.purple,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Status tes TOEFL Anda :",
              style: TextStyle(color: Colors.white),
            ),
            Text("LULUS", style: TextStyle(color: Colors.white, fontSize: 25)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Listening", style: TextStyle(color: Colors.white)),
                    Text("80", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Structure", style: TextStyle(color: Colors.white)),
                    Text("80", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Reading", style: TextStyle(color: Colors.white)),
                    Text("90", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
