import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sarprasonlinemobile/features/detail_item/widgets/custom_text.dart';

import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:sarprasonlinemobile/common_widgets/curves/curves_widget.dart';
import 'package:sarprasonlinemobile/features/detail_item/widgets/bottom_bar.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: const BottomBar(),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CurvedWidget(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  // color: Colors.grey,
                  child:  Stack(
                    children: [
                      SizedBox(
                        height: 250,
                        child: Center(
                          child: ClipRect(
                            child: Image(
                              image: const AssetImage('assets/images/laptop.png'),
                              fit: BoxFit.fill, 
                              width: MediaQuery.of(context).size.width,
                            ),
                          ),
                        ),
                      ),
                      CustomAppBar(
                        showBackArrow: true,
                        title: Text(
                          "Detail Page",
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ),
              const Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: "Laptop Asus", color: Colors.black, fontSize: 30, fontWeight: FontWeight.w600),
                    SizedBox(height: 20),
                    CustomText(text: "Informasi Barang", color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Jumlah Alat", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "2", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Nomer Seri", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "123456", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Merk", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "Asus", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    SizedBox(height: 8),
                    CustomText(text: "Informasi Siswa", color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Nisn", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "123456789", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Nama Lengkap", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "Nathan Tjoe Hubner", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Kelas", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "XII TKJ", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: "Nomer Handphone", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                        CustomText(text: "08123456789", color: Colors.grey, fontSize: 17, fontWeight: FontWeight.w400),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

