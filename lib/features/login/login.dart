import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';
import 'package:sarprasonlinemobile/features/register/register_page.dart';
import 'package:sarprasonlinemobile/bottom_navigation/navigation_menu.dart';
import 'package:sarprasonlinemobile/features/reset_password/input_nomor.dart';
import 'package:sarprasonlinemobile/features/reset_password/ubah_password.dart';

const _blueColor = Color(0xFF3B82F6);
class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B82F6),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                "assets/images/hero.png",
                fit: BoxFit.fill,
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17,vertical: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome",
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Form(
                      child: Column(
                        children: [
                          TextFormField(
                            controller: usernameController,
                            decoration: const InputDecoration(
                              labelText: "Username",
                              prefixIcon: Icon(Icons.person_2_rounded),
                              labelStyle: TextStyle(color: Colors.white),
                              prefixStyle: TextStyle(color: Colors.white),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.black54), 
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white), 
                              ),
                            ),
                            cursorColor: Colors.black
                          ),
                          TextFormField(
                            controller: passwordController,
                            decoration: const InputDecoration(
                              labelText: "Password",
                              prefixIcon: Icon(Icons.key),
                              labelStyle: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
                              prefixStyle: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.black54), 
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.white), 
                              ),
                            ),
                            cursorColor: Colors.black,
                            style: const TextStyle(fontFamily: 'Poppins'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Container(
                      height: 60,
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const DashboardPage())
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)
                          ),
                          backgroundColor: const Color(0xffF8F9FA),
                          elevation: 0,
                        ),
                        child: Text(
                          "Login",
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              color: _blueColor,
                              fontSize: 15,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                        )
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 60,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context,
                                MaterialPageRoute(builder: (_) => const InputNomorPage())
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
                              "Lupa Password",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                              ),
                            )
                          ),
                        ),
                        Container(
                          height: 60,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(context,
                                MaterialPageRoute(builder: (_) => const RegisterPage())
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
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                              ),
                            )
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}