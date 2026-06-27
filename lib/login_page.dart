import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final userController =
      TextEditingController();

  final passController =
      TextEditingController();

  bool isHidePassword = true;

  void login() {
    if (userController.text == "alfaris" &&
        passController.text == "3006") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const HomePage(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Username atau Password Salah",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(

        decoration:
            const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F766E),
              Color(0xFF14B8A6),
            ],
            begin:
                Alignment.topLeft,
            end:
                Alignment.bottomRight,
          ),
        ),

        child: Center(
          child:
              SingleChildScrollView(

            child: Padding(
              padding:
                  const EdgeInsets.all(
                24,
              ),

              child: Container(
                padding:
                    const EdgeInsets.all(
                  24,
                ),

                decoration:
                    BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(
                    25,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(
                        0.15,
                      ),
                      blurRadius: 20,
                      offset:
                          const Offset(
                        0,
                        10,
                      ),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    Container(
                      width: 100,
                      height: 100,

                      decoration:
                          const BoxDecoration(
                        color: Color(
                          0xFF0F766E,
                        ),
                        shape:
                            BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.school,
                        color:
                            Colors.white,
                        size: 60,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(
                      "LOGIN",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    const Text(
                      "Aplikasi Data Mahasiswa",
                      style: TextStyle(
                        color:
                            Colors.grey,
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    TextField(
                      controller:
                          userController,

                      decoration:
                          const InputDecoration(
                        labelText:
                            "Username",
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
                          passController,

                      obscureText:
                          isHidePassword,

                      decoration:
                          InputDecoration(
                        labelText:
                            "Password",

                        prefixIcon:
                            const Icon(
                          Icons.lock,
                        ),

                        suffixIcon:
                            IconButton(
                          icon: Icon(
                            isHidePassword
                                ? Icons
                                    .visibility
                                : Icons
                                    .visibility_off,
                          ),

                          onPressed:
                              () {

                            setState(
                              () {

                                isHidePassword =
                                    !isHidePassword;

                              },
                            );
                          },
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
                          ElevatedButton(
                        onPressed:
                            login,

                        child:
                            const Text(
                          "LOGIN",
                          style:
                              TextStyle(
                            fontSize:
                                18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(
                      "Masukkan Username dan Password dengan Benar",
                      textAlign:
                          TextAlign.center,
                      style:
                          TextStyle(
                        color:
                            Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}