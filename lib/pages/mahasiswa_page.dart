import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../form_mahasiswa_page.dart';

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() =>
      _MahasiswaPageState();
}

class _MahasiswaPageState
    extends State<MahasiswaPage> {

  List mahasiswa = [];
  bool isLoading = true;

  final String apiUrl =
      "https://script.google.com/macros/s/AKfycbwXqynZL1kCNw98z2cTc1c9-yjCnOfQnjKandMdRaB7_w2oFWBcMtbRa2VMhbaGnDWQ/exec";

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {

    setState(() {
      isLoading = true;
    });

    final response =
        await http.get(
      Uri.parse(apiUrl),
    );

    setState(() {
      mahasiswa =
          jsonDecode(response.body);
      isLoading = false;
    });
  }

  Future<void> hapusData(
    String id,
  ) async {

    final url =
        "$apiUrl?action=delete&id=$id";

    await http.get(
      Uri.parse(url),
    );

    getData();
  }

  void konfirmasiHapus(
    String id,
  ) {

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          "Konfirmasi",
        ),
        content: const Text(
          "Yakin ingin menghapus data ini?",
        ),
        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
              );
            },
            child: const Text(
              "Batal",
            ),
          ),

          ElevatedButton(
            onPressed: () async {

              Navigator.pop(
                context,
              );

              await hapusData(id);
            },
            child: const Text(
              "Hapus",
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Data Mahasiswa",
        ),
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  FormMahasiswaPage(
                apiUrl: apiUrl,
              ),
            ),
          );

          getData();
        },

        icon: const Icon(
          Icons.add,
        ),

        label: const Text(
          "Tambah",
        ),
      ),

      body: RefreshIndicator(
        onRefresh: getData,

        child: isLoading

            ? const Center(
                child:
                    CircularProgressIndicator(),
              )

            : Column(
                children: [

                  Container(
                    width:
                        double.infinity,
                    margin:
                        const EdgeInsets.all(
                      16,
                    ),
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration:
                        BoxDecoration(
                      gradient:
                          const LinearGradient(
                        colors: [
                          Color(
                            0xFF0F766E,
                          ),
                          Color(
                            0xFF14B8A6,
                          ),
                        ],
                      ),

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Icon(
                          Icons.people,
                          size: 50,
                          color:
                              Colors.white,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          "${mahasiswa.length}",
                          style:
                              const TextStyle(
                            color:
                                Colors.white,
                            fontSize: 28,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const Text(
                          "Total Mahasiswa",
                          style:
                              TextStyle(
                            color:
                                Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child:
                        ListView.builder(
                      itemCount:
                          mahasiswa.length,

                      itemBuilder:
                          (
                        context,
                        index,
                      ) {

                        return Card(
                          margin:
                              const EdgeInsets.symmetric(
                            horizontal:
                                16,
                            vertical: 6,
                          ),

                          elevation: 3,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              15,
                            ),
                          ),

                          child:
                              ListTile(

                            contentPadding:
                                const EdgeInsets.all(
                              12,
                            ),

                            leading:
                                CircleAvatar(
                              backgroundColor:
                                  const Color(
                                0xFF0F766E,
                              ),

                              child: Text(
                                mahasiswa[index]
                                        ["id"]
                                    .toString(),

                                style:
                                    const TextStyle(
                                  color:
                                      Colors.white,
                                ),
                              ),
                            ),

                            title: Text(
                              mahasiswa[index]
                                      ["nama"]
                                  .toString(),

                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            subtitle:
                                Padding(
                              padding:
                                  const EdgeInsets.only(
                                top: 4,
                              ),

                              child: Text(
                                mahasiswa[index]
                                        ["prodi"]
                                    .toString(),
                              ),
                            ),

                            trailing:
                                Row(
                              mainAxisSize:
                                  MainAxisSize.min,

                              children: [

                                IconButton(
                                  icon:
                                      const Icon(
                                    Icons.edit,
                                    color:
                                        Colors.blue,
                                  ),

                                  onPressed:
                                      () async {

                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) =>
                                                FormMahasiswaPage(
                                          apiUrl:
                                              apiUrl,
                                          data:
                                              mahasiswa[index],
                                        ),
                                      ),
                                    );

                                    getData();
                                  },
                                ),

                                IconButton(
                                  icon:
                                      const Icon(
                                    Icons.delete,
                                    color:
                                        Colors.red,
                                  ),

                                  onPressed:
                                      () {

                                    konfirmasiHapus(
                                      mahasiswa[index]
                                              ["id"]
                                          .toString(),
                                    );
                                  },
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