import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/features/login/login.dart';
import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';

const _blueColor = Color(0xFF3B82F6);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
              Container(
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
                    Text("Nathan Tjoe",
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(color: Colors.black54, fontSize: 20, fontWeight: FontWeight.w500
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      height: MediaQuery.of(context).size.height,
                      color: const Color(0xffF1F1F1),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(
                                "Teknik Komputer",
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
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
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.mode_edit_outline_outlined, color: _blueColor, size: 20),
                                          const SizedBox(width: 12),
                                          Text("Informasi Akun",
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(color: Colors.grey, fontSize: 17,),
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
                          const SizedBox(height: 20),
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
                          const SizedBox(height: 20),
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
              ),
              
            ],
          )
        ),
      ),
    );
  }
}