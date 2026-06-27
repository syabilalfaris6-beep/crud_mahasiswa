import 'package:flutter/material.dart';
import 'pages/mahasiswa_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Dashboard",
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(
                24,
              ),

              decoration:
                  BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    Color(0xFF0F766E),
                    Color(0xFF14B8A6),
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: const Column(
                children: [

                  CircleAvatar(
                    radius: 45,
                    backgroundColor:
                        Colors.white,

                    child: Icon(
                      Icons.school,
                      size: 50,
                      color: Color(
                        0xFF0F766E,
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 15,
                  ),

                  Text(
                    "Aplikasi Data Mahasiswa",
                    style: TextStyle(
                      color:
                          Colors.white,
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 5,
                  ),

                  Text(
                    "Flutter + Google Sheet",
                    style: TextStyle(
                      color:
                          Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Row(
              children: [

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                    ),

                    child: const Column(
                      children: [

                        Icon(
                          Icons.people,
                          size: 40,
                          color: Color(
                            0xFF0F766E,
                          ),
                        ),

                        SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Data",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                    ),

                    child: const Column(
                      children: [

                        Icon(
                          Icons.storage,
                          size: 40,
                          color: Color(
                            0xFF0F766E,
                          ),
                        ),

                        SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Database",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            GridView.count(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              children: [

                _menuCard(
                  context,
                  "Data Mahasiswa",
                  Icons.people,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const MahasiswaPage(),
                      ),
                    );
                  },
                ),

                _menuCard(
                  context,
                  "Tambah Data",
                  Icons.person_add,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const MahasiswaPage(),
                      ),
                    );
                  },
                ),

                _menuCard(
                  context,
                  "Informasi",
                  Icons.info,
                  () {
                    showAboutDialog(
                      context: context,
                      applicationName:
                          "CRUD Mahasiswa",
                      applicationVersion:
                          "1.0",
                    );
                  },
                ),

                _menuCard(
                  context,
                  "Logout",
                  Icons.logout,
                  () {
                    Navigator.pop(
                      context,
                    );
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              elevation: 3,

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  15,
                ),
              ),

              child: const Padding(
                padding:
                    EdgeInsets.all(16),

                child: Column(
                  children: [

                    Text(
                      "Tentang Aplikasi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Aplikasi CRUD Mahasiswa menggunakan Flutter dan Google Sheet sebagai database online.",
                      textAlign:
                          TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {

    return InkWell(
      onTap: onTap,

      borderRadius:
          BorderRadius.circular(
        15,
      ),

      child: Card(
        elevation: 4,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
            15,
          ),
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              size: 45,
              color:
                  const Color(
                0xFF0F766E,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              title,
              textAlign:
                  TextAlign.center,
              style: const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}