import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

import 'package:sarprasonlinemobile/features/dashboard/widgets/search_bar.dart';
import 'package:sarprasonlinemobile/features/dashboard/widgets/tab_bar.dart';
import 'package:sarprasonlinemobile/features/dashboard/widgets/circular_container.dart';
import 'package:sarprasonlinemobile/features/dashboard/model/item.dart';
import 'package:sarprasonlinemobile/features/detail_item/detail.dart';

import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/common_widgets/curves/curves_widget.dart';
import 'package:sarprasonlinemobile/bottom_navigation/navigation_menu.dart';
import 'package:sarprasonlinemobile/bottom_navigation/custom_nav.dart';

const _blueColor = Color(0xFF3B82F6);
const _darkblueColor = Color(0xff194185);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final controller = TextEditingController();
  List<Item> items = allItem;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // bottomNavigationBar: ,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  CurvedWidget(
                    child: Container(
                      color: _blueColor,
                      padding: const EdgeInsets.all(0),
                      child: SizedBox(
                        height: 240,
                        child: Stack(
                          children: [
                            Positioned(top: -50, right: -250, 
                              child: CircularContainer(
                                backgroundColor: Colors.white.withOpacity(0.1)
                              )
                            ),
                            Positioned(top: 50, right: -300, 
                              child: CircularContainer(backgroundColor: Colors.white.withOpacity(0.1)
                              )
                            ),
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                children: [
                                  const SizedBox(height: 60),
                                  SearchWidget(controller: controller),
                                  const SizedBox(height: 30),
                                  const TabBarWidget(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  CustomAppBar(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Nathan Tjoe",
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(color: Color(0xffD3D3D3), fontSize: 16, fontWeight: FontWeight.w400
                            ),
                          ),
                        ),
                        Text("Teknik Komputer",
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w500
                          ),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      IconButton(
                        onPressed: () {}, 
                        icon: const Icon(Iconsax.notification, color: Colors.white,
                        )
                      )
                    ],
                  ),
                ],
              ),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return GestureDetector(
                    onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailPage()));},
                    child: SizedBox(
                      height: 103,
                      child: Padding(padding: const EdgeInsets.symmetric(vertical: 0,horizontal: 10),
                        child: Card(
                          color: Colors.white,
                          surfaceTintColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), ),
                          child: Padding(
                            padding: const EdgeInsets.all(7),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(width: 75, height: 75, fit: BoxFit.cover,
                                  item.image),
                                ),
                                const SizedBox(width: 10,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.person_pin, color: _blueColor, size: 15,),
                                        const SizedBox(width: 3,),
                                        Text(style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(color: Colors.black,fontSize: 18, fontWeight: FontWeight.w500),
                                        ),
                                        item.nama),
                                      ],
                                    ),
                                    Text(style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(color: Colors.grey,fontSize: 14,),
                                    ),
                                    item.kelas),
                                    const SizedBox(height: 7),
                                    Text(style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(color: Colors.grey,fontSize: 17),
                                    ),
                                    item.deskripsi),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              // ListView.builder(
              //   physics: const NeverScrollableScrollPhysics(),
              //   shrinkWrap: true,
              //   itemCount: items.length,
              //   itemBuilder: (context, index) {
              //     final item = items[index];
              //     return GestureDetector(
              //       onTap: () => Navigator.push(
              //         context,
              //         MaterialPageRoute(builder: (context) => const DetailPage()),
              //       ),
              //       child: SizedBox(
              //         height: 105,
              //         child: Padding(
              //           padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 10),
              //           child: Card(
              //             color: Colors.white,
              //             surfaceTintColor: Colors.white,
              //             elevation: 1,
              //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              //             child: Padding(
              //               padding: const EdgeInsets.all(6),
              //               child: Stack( 
              //                 children: [
              //                   Positioned(
              //                     child: ClipRRect(
              //                       borderRadius: BorderRadius.circular(10),
              //                       child: Image.asset(
              //                         width: 70,
              //                         height: 70,
              //                         fit: BoxFit.cover,
              //                         item.image,
              //                       ),
              //                     ),
              //                   ),
              //                   Positioned(
              //                     left: 65,
              //                     child: Row(
              //                       mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              //                       children: [
              //                         Column(
              //                           crossAxisAlignment: CrossAxisAlignment.start,
              //                           children: [
              //                             Row(
              //                               children: [
              //                                 const Icon(Icons.person, color: _blueColor, size: 14),
              //                                 const SizedBox(width: 3),
              //                                 Text(
              //                                   item.nama,
              //                                   style: GoogleFonts.poppins(
              //                                     textStyle: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
              //                                   ),
              //                                 ),
              //                               ],
              //                             ),
              //                             Text(
              //                               item.kelas,
              //                               style: GoogleFonts.poppins(
              //                                 textStyle: const TextStyle(color: Colors.grey, fontSize: 14),
              //                               ),
              //                             ),
              //                             const SizedBox(height: 8),
              //                           ],
              //                         ),
              //                         const Icon(Iconsax.info_circle5, color: _blueColor, size: 18),
              //                       ],
              //                     ),
              //                   ),
              //                   Positioned(
              //                     top: 60,
              //                     child: Text(
              //                       item.deskripsi,
              //                       style: GoogleFonts.poppins(
              //                         textStyle: const TextStyle(color: Colors.grey, fontSize: 17),
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}






