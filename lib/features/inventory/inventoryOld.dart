import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/common_widgets/curves/curves_widget.dart';
import 'package:sarprasonlinemobile/features/dashboard/dashboard.dart';
import 'package:sarprasonlinemobile/features/detail_item/detail.dart';
import 'package:sarprasonlinemobile/features/inventory/widgets/search_bar.dart';
import 'package:sarprasonlinemobile/features/inventory/model/item_inventory.dart';
import 'package:sarprasonlinemobile/features/tambah_barang/tambah_barang.dart';
import 'package:http/http.dart' as http;

const _blueColor = Color(0xFF3B82F6);
const _darkblueColor = Color(0xff194185);

class InventoryPageOld extends StatefulWidget {
  const InventoryPageOld({super.key});

  @override
  State<InventoryPageOld> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPageOld> {
  final controller = TextEditingController();
  // List<Item> items = allItem;
  List itemList = [];

  getAllItems()async{
    var response = await http.get(Uri.parse("http://192.168.1.9/api_sarpras/list_inventory.php"));
    if (response.statusCode == 200) {
      setState(() {
        itemList = json.decode(response.body);
      });
      print(itemList);
      return itemList;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllItems();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                title: Text(
                  "Inventory Page",
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w400
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //SearchWidget(controller: controller),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text("Total Items:",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w400
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text("10",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          height: 50,
                          width: 160,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const TambahBarangPage())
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
                              "Tambah Barang",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            )
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: itemList.length,
                      itemBuilder: (context, index) {
                        final item = itemList[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
                          child: Container(
                            height: 150,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 12,
                                  bottom: 0,
                                  child: Container(
                                    height: 130,
                                    width: MediaQuery.of(context).size.width * 0.9,
                                    child: Card(
                                      color: _darkblueColor,
                                      surfaceTintColor: _darkblueColor,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), ),
                                    ),
                                  )
                                ),
                                Positioned(
                                  top: 12,
                                  left: 4,
                                  bottom: 0,
                                  child: Container(
                                    height: 140,
                                    width: MediaQuery.of(context).size.width * 0.9,
                                    // decoration: BoxDecoration(borderRadius: BorderRadius.circular(0),boxShadow: [ 
                                    //     BoxShadow(color: Colors.grey.withOpacity(0.3),offset: const Offset(-10, 10), blurRadius: 20,spreadRadius: 4,),
                                    //   ],
                                    // ),
                                      child: Card(
                                        color: Colors.white,
                                        surfaceTintColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Row(
                                            children: [
                                              Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    height: 40,
                                                    width: 40,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(color: const Color(0xffD3D3D3), width: 1),
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                    item['stok'],
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
                                                    ),
                                                  ),
                                                    ),
                                                  ),
                                                  Text("Stok",
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w300
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(width: 8),
                                              Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(width: 3,),
                                                  Text(
                                                    item['nama_barang'],
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    children: [
                                                      Text("Seri",
                                                        style: GoogleFonts.poppins(
                                                          textStyle: const TextStyle(color: Colors.black, fontSize: 16
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 6,),
                                                      // Text(
                                                      //   item['nomor_seri'],
                                                      //   style: GoogleFonts.poppins(
                                                      //     textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                                                      //   ),
                                                      // ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text("Merk",
                                                        style: GoogleFonts.poppins(
                                                          textStyle: const TextStyle(color: Colors.black, fontSize: 16
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 6,),
                                                      // Text(
                                                      //   item['merk'],
                                                      //   style: GoogleFonts.poppins(
                                                      //     textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                                                      //   ),
                                                      // ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  bottom: 0, 
                                  child: Card(
                                    // elevation: 1,
                                    // shadowColor: Colors.grey.withOpacity(0.5),
                                    // shape: RoundedRectangleBorder(
                                    //   borderRadius: BorderRadius.circular(15),
                                    // ),
                                    child: Container(
                                      height: 120,
                                      width: 120,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [ 
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            offset: const Offset(-5, -5,), 
                                            blurRadius: 15,
                                            spreadRadius: 4,
                                          ),
                                        ],
                                        image: const DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage("assets/images/laptop.png")
                                        )
                                      ),
                                    ),
                                  )
                                ),
                                // Positioned(
                                //   child: 
                                //     Column(
                                      
                                //     )  
                                // )
                              ],
                            ),
                          ),
                        );
                        
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
