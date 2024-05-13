import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/features/login/login.dart';

const _blueColor = Color(0xFF3B82F6);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomSheet: ClipRect(
          child: Container(
            height: 50,
            width: 160,
            margin: EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage())
                );
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                ),
                backgroundColor: _blueColor,
                elevation: 2, 
                // minimumSize: Size(MediaQuery.of(context).size.width, 60),
              ),
              child: Text(
                "Logout",
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500
                  ),
                ),
              )
            ),
          ),
        ),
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
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Container(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              "assets/images/laptop.png",
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Nathan Tjoe",
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(color: _blueColor, fontSize: 20, fontWeight: FontWeight.w500
                                  ),
                                ),
                              ),
                              Text("Teknik Komputer",
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.w400
                                ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      Column(
                        children: [
                          Container(
                            height: 60,
                            width: MediaQuery.of(context).size.width,
                            color: Colors.lightBlue,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Iconsax.profile_2user, color: Colors.grey, size: 20),
                                    SizedBox(width: 12),
                                    Text("Informasi Akun",
                                      style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w500
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(Iconsax.profile_2user, color: Colors.grey, size: 20),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 60,
                            width: MediaQuery.of(context).size.width,
                            color: Colors.lightBlue,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Iconsax.profile_2user, color: Colors.grey, size: 20),
                                    SizedBox(width: 12),
                                    Text("Ubah Password",
                                      style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w500
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(Iconsax.arrow_right, color: Colors.grey, size: 20),
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              
            ],
          )
        ),
      ),
    );
  }
}