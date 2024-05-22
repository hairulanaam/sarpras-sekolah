import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import 'package:sarprasonlinemobile/features/login/login.dart';

const _blueColor = Color(0xFF3B82F6);

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterState();
}

String? selectedGender;

class _RegisterState extends State<RegisterPage> {
  TextEditingController namaController = TextEditingController(); 
  TextEditingController nomerController = TextEditingController();
  TextEditingController jurusanController = TextEditingController(); 
  TextEditingController usernameController = TextEditingController(); 
  TextEditingController passwordController = TextEditingController(); 

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: _blueColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16,16,16,0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    icon: const Icon(Iconsax.arrow_left), color: Colors.white,
                    onPressed: () {
                      Navigator.pop(context,
                        MaterialPageRoute(builder: (_) => const LoginPage())
                      );
                    },
                  ), 
                ),
                const SizedBox(height: 25),
                Text(
                  "Masukkan data diri anda",
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Form(child: 
                  Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Nama Lengkap",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: namaController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 1.5),
                              ),
                              counterText: '',
                              hintText: 'Masukkan nama lengkap',
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black12,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Form ini wajib diisi';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Nomer Telepon",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: nomerController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 1.5),
                              ),
                              counterText: '',
                              hintText: 'Masukkan nomer telepon',
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black12,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Form ini wajib diisi';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                      // DropdownButtonFormField<String>(
                      //   decoration: InputDecoration(
                      //     labelText: "Jenis Kelamin",
                      //     prefixIcon: const Icon(Icons.call), 
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(10),
                      //       borderSide: BorderSide.none,
                      //     ),
                      //     filled: true, 
                      //     fillColor: Colors.white, 
                      //   ),
                      //   value: selectedGender,
                      //   onChanged: (String? newValue) {
                      //     setState(() {
                      //       selectedGender = newValue!;
                      //     });
                      //   },
                      //   items: <String>['Laki-laki', 'Perempuan'] 
                      //       .map<DropdownMenuItem<String>>((String value) {
                      //     return DropdownMenuItem<String>(
                      //       value: value,
                      //       child: Text(value),
                      //     );
                      //   }).toList(),
                      // ),
                      const SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Jurusan",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: jurusanController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 1.5),
                              ),
                              counterText: '',
                              hintText: 'Masukkan nama jurusan',
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black12,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Form ini wajib diisi';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Username",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: usernameController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 1.5),
                              ),
                              counterText: '',
                              hintText: 'Masukkan username',
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black12,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Form ini wajib diisi';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Password",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 1.5),
                              ),
                              counterText: '',
                              hintText: 'Masukkan password',
                              hintStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black12,
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Form ini wajib diisi';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ],
                  )
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Container(
            height: 60,
            width: MediaQuery.of(context).size.width,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LoginPage())
                );
              },
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                  ),
                  backgroundColor: const Color(0xFF3B82F6),
                  elevation: 0,
                ),
              child: Text(
                "Register",
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500),
                ),
              )
            ),
          ),
        ),
      ),
    );
  }
}