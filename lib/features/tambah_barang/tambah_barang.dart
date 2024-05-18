import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sarprasonlinemobile/bottom_navigation/navigation_menu.dart';
import 'package:sarprasonlinemobile/common_widgets/appbar/appbar.dart';
import 'package:image_picker/image_picker.dart';

const _blueColor = Color(0xFF3B82F6);
class TambahBarangPage extends StatefulWidget {
  const TambahBarangPage({
    super.key});

  @override
  State<TambahBarangPage> createState() => _TambahBarangPageState();
}

class _TambahBarangPageState extends State<TambahBarangPage> {
  int _counter = 0;
  
  @override
  Widget build(BuildContext context) {
    Future<void> _openGallery() async {
      var imagePicker = ImagePicker(); 
      var pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    }

    void _increment() {
      setState(() {
        _counter++;
      });
    }

  void _decrement() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xffF1F1F1),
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
                padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 18),
                child: Form(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Nama Barang",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(color: Colors.black54, fontSize: 17
                              ),
                            ),
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              filled: true, 
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.blue, width: 1.5), 
                              ),
                              counterText: '', // Hide counter text
                              hintText: 'Masukkan nama barang',
                              hintStyle: const TextStyle(fontSize: 16,color: Colors.black12,),
                              //suffixIcon: const Icon(Icons.error, color: Colors.blue,size: 20),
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
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Jumlah Alat",
                                  style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(color: Colors.black54, fontSize: 17
                                    ),
                                  ),
                                ),
                                TextFormField(
                                  readOnly: true,
                                  controller: TextEditingController(text: '$_counter'),
                                  textAlign: TextAlign.center,
                                  decoration: InputDecoration(
                                    filled: true, 
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    ),
                                    suffixIcon: IconButton(
                                      onPressed: _increment,
                                      icon: Icon(Iconsax.add_circle5, size: 37, color: Colors.blue.withOpacity(0.8)),
                                    ),
                                    prefixIcon: IconButton(
                                      onPressed: _decrement,
                                      icon: Icon(Iconsax.minus_cirlce5, size: 37, color: Colors.blue.withOpacity(0.8)),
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
                          ),
                          const SizedBox(width: 10), 
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Nomer Seri",
                                  style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(color: Colors.black54, fontSize: 17
                                    ),
                                  ),
                                ),
                                TextFormField(
                                  decoration: InputDecoration(
                                    filled: true, 
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.blue, width: 1.5), 
                                    ),
                                    counterText: '', // Hide counter text
                                    hintText: 'Masukkan nomer seri',
                                    hintStyle: const TextStyle(fontSize: 16,color: Colors.black12,),
                                    //suffixIcon: const Icon(Icons.error, color: Colors.blue,size: 20),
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
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Merk Barang",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(color: Colors.black54, fontSize: 17
                              ),
                            ),
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              filled: true, 
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.blue, width: 1.5), 
                              ),
                              counterText: '', // Hide counter text
                              hintText: 'Masukkan merk barang',
                              hintStyle: const TextStyle(fontSize: 16,color: Colors.black12,),
                              //suffixIcon: const Icon(Icons.error, color: Colors.blue,size: 20),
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
                      const SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Foto Barang",
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(color: Colors.black54, fontSize: 17
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _openGallery(); 
                            },
                            child: Container(
                              height: 150,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: Colors.white, 
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Center(
                                child: Icon(Icons.add_photo_alternate, color: Colors.grey, size: 50), 
                              ),
                            ),
                          ),
                        ],
                      ),

                    ],
                  )
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 18),
          child: Container(
            height: 60,
            width: MediaQuery.of(context).size.width,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NavigationMenu())
                );
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                ),
                backgroundColor: _blueColor,
                elevation: 0,
              ),
              child: Text(
                "Tambah",
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500
                  ),
                ),
              )
            ),
          ),
        ),
      ),
    );
  }
}