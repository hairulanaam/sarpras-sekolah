import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';
import 'package:sarprasonlinemobile/features/register/register_page.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B82F6),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text("Welcome to sarpras app",
                style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Image.asset(
              'assets/images/boxs.png',
              fit: BoxFit.fill,
              height: 400,
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context, 
                          builder: (BuildContext context) {
                            return Container(
                              // padding: EdgeInsets.all(0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(25),
                                    child: Container(
                                      decoration: const BoxDecoration(
                                        borderRadius:
                                        BorderRadius.only(
                                          topRight: Radius.circular(80),
                                          topLeft: Radius.circular(80)
                                        )
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Login",
                                                    style: GoogleFonts.poppins(
                                                    textStyle: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 40,
                                                      fontWeight: FontWeight.w500),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              const Spacer(),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          // Column(
                                          //   crossAxisAlignment: CrossAxisAlignment.start,
                                          //     children: [
                                          //       const Text(
                                          //         "Username",
                                          //         style: TextStyle(
                                          //           fontSize: 18,
                                          //           fontWeight: FontWeight.normal,
                                          //         ),
                                          //       ),
                                          //       const SizedBox(
                                          //         height: 8
                                          //       ),
                                          //       TextField(
                                          //         decoration: InputDecoration(
                                          //           border: OutlineInputBorder(
                                          //             borderRadius: BorderRadius.circular(10),
                                          //           ),
                                          //           suffixIcon: InkWell(
                                          //             onTap: () {},
                                          //             child: const Icon(Icons.visibility_outlined),
                                          //           ),
                                          //           isDense: true,
                                          //         ),
                                          //       ),
                                          //     ],
                                          // ), 
                                          // const SizedBox(
                                          //   height: 15,
                                          // ),
                                          // Column(
                                          //   crossAxisAlignment: CrossAxisAlignment.start,
                                          //   children: [
                                          //     const Text(
                                          //       "Password",
                                          //       style: TextStyle(
                                          //         fontSize: 18,
                                          //         fontWeight: FontWeight.normal,
                                          //       ),
                                          //     ),
                                          //     const SizedBox(
                                          //       height:8
                                          //     ),
                                          //     TextField(
                                          //       decoration: InputDecoration(
                                          //         border: OutlineInputBorder(
                                          //           borderRadius: BorderRadius.circular(10)
                                          //         ),
                                          //         suffixIcon: InkWell(
                                          //           onTap: () {},
                                          //           child: const Icon(Icons.visibility_outlined),
                                          //         ),
                                          //         isDense: true,
                                          //       ),
                                          //     ),
                                          //   ],
                                          // ),
                                          TextFormField(
                                            decoration: InputDecoration(
                                              labelText: "Username",
                                              prefixIcon: const Icon(Iconsax.user_edit),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          TextFormField(
                                            decoration: InputDecoration(
                                              labelText: "Password",
                                              prefixIcon: const Icon(Iconsax.check),
                                              suffixIcon: const Icon(Iconsax.eye_slash),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),             
                                          const SizedBox(
                                            height: 30,
                                          ),
                                          Container(
                                            height: 60,
                                            width: double.infinity,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                                              children: [
                                                Text(
                                                  "Forgot Password?",
                                                  style: GoogleFonts.poppins(
                                                    textStyle: const TextStyle(
                                                      color: Color(0xFF3B82F6), 
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.w500
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.push(context,
                                                      MaterialPageRoute(builder: (_) => const DashboardPage())
                                                    );
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(15)
                                                    ),
                                                    backgroundColor: const Color(0xFF3B82F6),
                                                    elevation: 0,
                                                    minimumSize: Size(MediaQuery.of(context).size.width * 0.4, 60), 
                                                  ),
                                                  child: Text(
                                                    "Login",
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w500
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),


                                          const SizedBox(
                                            height: 15,
                                          ),
                                          // Row(
                                          //   mainAxisAlignment: MainAxisAlignment.center,
                                          //   crossAxisAlignment: CrossAxisAlignment.center,
                                          //   children: [
                                          //     Text(
                                          //       "Belum Punya Akun?",
                                          //       style: GoogleFonts.poppins(
                                          //       textStyle: const TextStyle(
                                          //         color: Colors.black,
                                          //         fontSize: 16),
                                          //       ),
                                          //     ),
                                          //     Text(
                                          //       "Daftar",
                                          //       style: GoogleFonts.poppins(
                                          //       textStyle: const TextStyle(
                                          //         color: Colors.blue,
                                          //         fontSize: 16),
                                          //       ),
                                          //     ),
                                          //   ],
                                          // )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }
                        );
                      },
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      child: Text(
                        "Login",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            color: Color(0xFF3B82F6),
                            fontSize: 15,
                            fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width,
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
            ),
            
          ],
        ),
      ),
    );
  }
}