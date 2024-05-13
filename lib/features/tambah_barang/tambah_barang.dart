import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:image_picker/image_picker.dart';

class TambahBarangPage extends StatelessWidget {
  const TambahBarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> _openGallery() async {
      var imagePicker = ImagePicker(); // Buat instance dari ImagePicker
      var pickedFile = await imagePicker.pickImage(source: ImageSource.gallery); // Panggil metode pickImage()
      // Lakukan sesuatu dengan pickedFile (misalnya menampilkan gambar yang dipilih)
    }

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                showBackArrow: true,
                title: Text(
                  "Add Items",
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Form(
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Nama Barang",
                          // prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black, width: 1),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: "Jumlah Alat",
                                // prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.black, width: 1),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: "Nomer Seri",
                                // prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Colors.black, width: 1),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Merk",
                          // prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black, width: 1),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          _openGallery(); // Panggil fungsi untuk membuka galeri
                        },
                        child: Container(
                          height: 100,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 1),
                          ),
                          child: Center(
                            child: Icon(Icons.add_photo_alternate, color: Colors.grey, size: 50), // Icon untuk menambahkan gambar
                          ),
                        ),
                      ),

                    ],
                  )
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}