import 'package:flutter/material.dart';

class CardTest extends StatelessWidget {
  //
  const CardTest({Key? key}) : super(key: key);

  //
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              height: 230,
              child: Stack(
                children: [
                  Positioned(
                    top: 35,
                    right: 20,
                    child: Material(
                      child: Container(
                        height: 180,
                        width: MediaQuery.of(context).size.width * 0.9,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(0),
                          boxShadow: [ // Menggunakan List untuk boxShadow
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              offset: Offset(-10, 10), // Menggunakan Offset
                              blurRadius: 20,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Card(
                      elevation: 0,
                      shadowColor: Colors.grey.withOpacity(0.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            fit: BoxFit.fill,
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
          ),
        )
      )
    );
  }
}