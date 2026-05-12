import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int currentIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    RecipePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: "Resep",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {

  final List<String> kategori = [
    "Makanan",
    "Minuman",
    "Dessert",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [

            Stack(
              children: [

                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.orange,
                        Colors.deepOrange,
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 80,
                  left: 20,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Recipe App",
                        style: TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Temukan Resep Favoritmu",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16.0),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Kategori",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: kategori.map((item) {

                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius:
                              BorderRadius.circular(12),
                        ),

                        child: Text(
                          item,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecipePage extends StatelessWidget {

  final List<String> makanan = [
    "Nasi Goreng",
    "Mie Ayam",
    "Sate Ayam",
    "Bakso",
  ];

  final List<String> minuman = [
    "Es Teh",
    "Jus Alpukat",
    "Kopi Susu",
    "Milkshake",
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,

      child: Scaffold(
        appBar: AppBar(
          title: Text("Daftar Resep"),

          bottom: TabBar(
            tabs: [
              Tab(text: "Makanan"),
              Tab(text: "Minuman"),
            ],
          ),
        ),

        body: TabBarView(
          children: [

            ListView.builder(
              itemCount: makanan.length,

              itemBuilder: (context, index) {

                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [

                      Icon(
                        Icons.fastfood,
                        size: 40,
                        color: Colors.orange,
                      ),

                      SizedBox(width: 15),

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            makanan[index],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("Resep Enak dan Mudah"),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),

            ListView.builder(
              itemCount: minuman.length,

              itemBuilder: (context, index) {

                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [

                      Icon(
                        Icons.local_drink,
                        size: 40,
                        color: Colors.orange,
                      ),

                      SizedBox(width: 15),

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            minuman[index],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text("Minuman Segar"),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  final TextEditingController namaController =
      TextEditingController();

  final TextEditingController makananController =
      TextEditingController();

  String nama = "";
  String favorit = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Profile"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          children: [

            TextField(
              controller: namaController,

              decoration: InputDecoration(
                labelText: "Masukkan Nama",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: makananController,

              decoration: InputDecoration(
                labelText:
                    "Makanan Favorit",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  nama = namaController.text;
                  favorit =
                      makananController.text;
                });
              },

              child: Text("Simpan"),
            ),

            SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius:
                    BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    "Nama : $nama",
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Makanan Favorit : $favorit",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}