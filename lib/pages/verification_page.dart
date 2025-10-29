import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_app/widgets/my_form.dart';

class VerificationPage extends StatelessWidget {
  final String phoneNumber;

  const VerificationPage({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: const Color(0xFFF2F2F2),
        elevation: 0,
        shape: Border(
          bottom: BorderSide(
            width: 1,
            color: Colors.black.withValues(alpha: 0.28),
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 24,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          SizedBox(height: size.height * 0.1),
                          Text(
                            "Tasdiqlash kodi +998 $phoneNumber telefon raqamiga yuborildi",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.sora(
                              fontWeight: FontWeight.w400,
                              fontSize: 19,
                            ),
                          ),
                          const SizedBox(height: 22),
                          const MyForm(),
                          const SizedBox(height: 30),
                        ],
                      ),
                      Column(
                        children: [
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: "Qandaydir muammo yuzaga kelgan bo’lsa ",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              children: const [
                                TextSpan(
                                  text: "Yordam xizmatiga ",
                                  style: TextStyle(color: Color(0xFF3169FF)),
                                ),
                                TextSpan(text: "murojaat qiling"),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFFFF00),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                shadowColor: Colors.transparent,
                                elevation: 0,
                              ),
                              onPressed: () {},
                              child: Text(
                                "Kodni qayta olish",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
