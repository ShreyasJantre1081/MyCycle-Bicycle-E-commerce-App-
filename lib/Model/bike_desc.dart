import 'package:flutter/material.dart';

class BikeDesc extends StatelessWidget {
  final String name;
  final String image;
  final String bikeImg;

  const BikeDesc({super.key, required this.name, required this.image,required this.bikeImg});

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          gradient: LinearGradient(
                            colors: [
                              Color.fromRGBO(55, 182, 233, 1),
                              Color.fromRGBO(72, 92, 236, 1),
                              Color.fromRGBO(75, 76, 237, 1),
                            ],
                            begin: AlignmentGeometry.topLeft,
                            end: AlignmentGeometry.bottomRight,
                          ),
                        ),
                        child: Image.asset(image),
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 310,
                  width: 270,
                  child: Image.asset(
                    bikeImg,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          );
  }
}
