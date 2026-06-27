import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormMahasiswaPage extends StatefulWidget {
  final String apiUrl;
  final Map? data;

  const FormMahasiswaPage({
    super.key,
    required this.apiUrl,
    this.data,
  });

  @override
  State<FormMahasiswaPage> createState() =>
      _FormMahasiswaPageState();
}

class _FormMahasiswaPageState
    extends State<FormMahasiswaPage> {

  final idController =
      TextEditingController();

  final namaController =
      TextEditingController();

  final prodiController =
      TextEditingController();

  bool get isEdit =>
      widget.data != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {

      idController.text =
          widget.data!["id"]
              .toString();

      namaController.text =
          widget.data!["nama"]
              .toString();

      prodiController.text =
          widget.data!["prodi"]
              .toString();
    }
  }

  Future<void> simpan() async {

    String url;

    if (isEdit) {

      url =
          "${widget.apiUrl}"
          "?action=update"
          "&id=${idController.text}"
          "&nama=${Uri.encodeComponent(namaController.text)}"
          "&prodi=${Uri.encodeComponent(prodiController.text)}";

    } else {

      url =
          "${widget.apiUrl}"
          "?action=create"
          "&id=${idController.text}"
          "&nama=${Uri.encodeComponent(namaController.text)}"
          "&prodi=${Uri.encodeComponent(prodiController.text)}";
    }

    final response =
        await http.get(
      Uri.parse(url),
    );

    print(response.body);

    if (mounted) {

      Navigator.pop(
        context,
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          isEdit
              ? "Edit Mahasiswa"
              : "Tambah Mahasiswa",
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(
          16,
        ),

        child: Column(
          children: [

            Container(
              width: double.infinity,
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
                    Icons.school,
                    color:
                        Colors.white,
                    size: 50,
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    isEdit
                        ? "Edit Data Mahasiswa"
                        : "Tambah Data Mahasiswa",

                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              elevation: 4,

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Padding(
                padding:
                    const EdgeInsets.all(
                  20,
                ),

                child: Column(
                  children: [

                    TextField(
                      controller:
                          idController,

                      enabled:
                          !isEdit,

                      decoration:
                          const InputDecoration(
                        labelText:
                            "ID Mahasiswa",

                        prefixIcon:
                            Icon(
                          Icons.badge,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    TextField(
                      controller:
                          namaController,

                      decoration:
                          const InputDecoration(
                        labelText:
                            "Nama Mahasiswa",

                        prefixIcon:
                            Icon(
                          Icons.person,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    TextField(
                      controller:
                          prodiController,

                      decoration:
                          const InputDecoration(
                        labelText:
                            "Program Studi",

                        prefixIcon:
                            Icon(
                          Icons.menu_book,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 25,
                    ),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 55,

                      child:
                          ElevatedButton.icon(
                        onPressed:
                            simpan,

                        icon: Icon(
                          isEdit
                              ? Icons.edit
                              : Icons.save,
                        ),

                        label: Text(
                          isEdit
                              ? "UPDATE DATA"
                              : "SIMPAN DATA",

                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                            fontSize:
                                16,
                          ),
                        ),
                      ),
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
}