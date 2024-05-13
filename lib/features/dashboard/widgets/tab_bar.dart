import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _blueColor = Color(0xFF3B82F6);
const _darkblueColor = Color(0xff194185);

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // border: Border.all(color: Color(0xffF2F4F7), width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DefaultTabController(
        length: 3, 
        child: Column(
          children: [
            Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              child: TabBar(
                physics: const ClampingScrollPhysics(),
                  // padding: EdgeInsets.fromLTRB(left, top, right, bottom),
                  unselectedLabelColor: Colors.white,
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: _blueColor,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: _darkblueColor,
                  ),
                tabs: [
                  Stack(
                    children: [
                      Tab(
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Pengajuan",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 5,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: Text(
                              "5",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 10
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      Tab(
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Dipinjam",
                              style: GoogleFonts.poppins(
                                color: Colors.white, 
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 5,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Center(
                            child: Text(
                              "0",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 10
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Tab(
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "Riwayat",
                          style: GoogleFonts.poppins(
                            color: Colors.white, 
                          ),
                        ),
                      ),
                    ),
                  )
                ]
              ),
            )
          ],
        )
      ),
    );
  }
}
