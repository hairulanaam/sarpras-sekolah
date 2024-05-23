import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/features/login/login.dart';
import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';
import 'package:http/http.dart' as http;
import 'package:sarprasonlinemobile/features/reset_password/input_nomor.dart';

const _blueColor = Color(0xFF3B82F6);

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List profile = [];

  @override
  void initState() {
    super.initState();
    getProfile();
  }

  getProfile() async {
    var response = await http.get(Uri.parse("http://192.168.1.19/api_sarpras/profil_akun.php"));
    if (response.statusCode == 200) {
      setState(() {
        profile = json.decode(response.body);
      });
      print(profile);
      return [profile];
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                title: Text(
                  "Profile Account",
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w400
                    ),
                  ),
                ),
              ),
              profile.isEmpty
                ? const Center(child: CircularProgressIndicator())
                :Container(
                    height: MediaQuery.of(context).size.height,
                child: ListView.builder(
                  itemCount: profile.length,
                  itemBuilder: (context, index) {
                  return Container(
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset(
                            "assets/images/laptop.png",
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          profile[index]['nama'],
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              color: Colors.black54,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          profile[index]['jurusan'],
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              color: Colors.blue,
                              fontSize: 19,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height,
                          color: const Color(0xffF1F1F1),
                          child: Column(
                            children: [
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const DashboardPage()),
                                    );
                                  },
                                  child: Container(
                                    height: 60,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10), 
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.phone, color: _blueColor, size: 20),
                                          const SizedBox(width: 12),
                                            Text(
                                            profile[index]['nomor_hp'],
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 17,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const InputNomorPage()),
                                    );
                                  },
                                  child: Container(
                                    height: 60,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10), 
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(Icons.enhanced_encryption_outlined, color: _blueColor, size: 20),
                                              const SizedBox(width: 12),
                                              Text("Ubah Password",
                                                style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(color: Colors.grey, fontSize: 17),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[200], size: 24),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LoginPage()),
                                    );
                                  },
                                  child: Container(
                                    height: 60,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10), 
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.logout_rounded, color: Colors.red, size: 20),
                                          const SizedBox(width: 12),
                                          Text("Keluar",
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(color: Colors.grey, fontSize: 17),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                        }
                ),
              ),
              
            ],
          )
        ),
      ),
    );
  }
}