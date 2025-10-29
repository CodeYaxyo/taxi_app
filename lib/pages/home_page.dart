import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_app/model/location_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<LocationModel> locations = [
    LocationModel(
      address: "Nurxona ko’chasi, 26",
      city: "Qarshi, Qashqadaryo viloyati",
    ),
    LocationModel(
      address: "Darga ko’chasi, 2/9",
      city: "Qarshi, Qashqadaryo viloyati",
    ),
    LocationModel(
      address: "Yerqo’rg’on dehqon bozori",
      city: "Qarshi, Qashqadaryo viloyati",
    ),
    LocationModel(address: "Chevar", city: "Qarshi, Qashqadaryo viloyati"),
    LocationModel(
      address: "Amir Temur ko’chasi, 1/209",
      city: "Qarshi, Qashqadaryo viloyati",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
          ),
        ),
        title: Image.asset("images/logo.png", height: size.width * 0.1),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6AEF5E),
                elevation: 0,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  Image.asset(
                    "images/logo-icon.png",
                    height: size.width * 0.05,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "0.00",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: size.width > 600 ? 17 : 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(21, 0, 21, 20),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Qumota ko’chasi, 18",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          fontSize: size.width > 600 ? 18 : 15,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(75, 84, 90, 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward_ios,
                          color: Color(0xFF3E4958),
                          size: 12,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 30, bottom: 5),
                    width: double.infinity,
                    height: size.width * 0.4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9),
                      borderRadius: BorderRadius.circular(30),
                      image: const DecorationImage(
                        image: AssetImage("images/car.png"),
                        fit: BoxFit.cover,
                        alignment: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Taksi",
                        style: GoogleFonts.prompt(
                          fontWeight: FontWeight.w400,
                          fontSize: size.width > 600 ? 21 : 17,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Icon(
                        Icons.circle,
                        size: 7,
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "4+ daq",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          fontSize: size.width > 600 ? 20 : 16,
                          color: Colors.black.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    width: double.infinity,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBEBEB),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.search),
                        Text(
                          "Nima qidiryapsiz?",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: size.width > 600 ? 19 : 16,
                            color: Colors.black.withValues(alpha: 0.75),
                          ),
                        ),
                        Container(
                          width: size.width * 0.06,
                          height: size.width * 0.06,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(75, 84, 90, 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward_ios,
                            color: Color(0xFF3E4958),
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...locations.map((location) {
                    return Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            location.address,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w400,
                              fontSize: size.width > 600 ? 17 : 14,
                              color: const Color(0xFF4B545A),
                            ),
                          ),
                          subtitle: Text(
                            location.city,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w400,
                              fontSize: size.width > 600 ? 15 : 12,
                              color: const Color(0xFF97ADB6),
                            ),
                          ),
                          leading: Container(
                            decoration: const BoxDecoration(
                              color: Color(0xFFD5DDE0),
                              shape: BoxShape.circle,
                            ),
                            width: size.width * 0.1,
                            height: size.width * 0.1,
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          color: const Color(0xFFD5DDE0),
                          margin: EdgeInsets.only(left: size.width * 0.14),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
