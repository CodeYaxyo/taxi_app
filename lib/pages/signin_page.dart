import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:taxi_app/pages/verification_page.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  late final TextEditingController _phoneController;
  String? _errorText;

  @override
  void initState() {
    super.initState();

    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();

    _phoneController.dispose();
  }

  final phoneFormatter = MaskTextInputFormatter(
    mask: '## ### ## ##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  void _validate() {
    setState(() {
      final value = _phoneController.text.replaceAll(" ", "");
      if (value.isEmpty) {
        _errorText = "Iltimos raqamni kiriting";
      } else if (value.length < 9) {
        _errorText = "Iltimos to‘liq raqamni kiriting";
      } else {
        _errorText = null;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                VerificationPage(phoneNumber: _phoneController.text),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 21,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Column(
                          children: [
                            Image.asset("images/logo.png"),
                            const SizedBox(height: 24),
                            const Text(
                              "Raqamingizni kiriting",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 26,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              "Raqamga tasdiqlash kodi yuboriladi",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 17,
                                color: const Color(0xFFB4B4B4),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Container(
                              height: 47,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE2E2E2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFC3C3C3),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "+998",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _phoneController,
                                      keyboardType: TextInputType.phone,
                                      inputFormatters: [phoneFormatter],
                                      decoration: InputDecoration(
                                        hintText: "00 000 00 00",
                                        hintStyle: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 18,
                                          color: const Color(0xFF979797),
                                        ),
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        isDense: true,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                              vertical: 3,
                                              horizontal: 8,
                                            ),
                                      ),
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_errorText != null) ...[
                              const SizedBox(height: 5),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  _errorText!,
                                  style: GoogleFonts.poppins(
                                    fontSize: size.width > 450 ? 18 : 14,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        Column(
                          children: [
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: "Tizimga kirish bilan siz ",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(
                                    text: "foydalanish shartlari",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: const Color(0xFF3169FF),
                                    ),
                                  ),
                                  const TextSpan(text: "ga rozilik bildirasiz"),
                                ],
                              ),
                            ),
                            const SizedBox(height: 9),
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
                            const SizedBox(height: 29),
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
                                onPressed: _validate,
                                child: Text(
                                  "Kirish",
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
      ),
    );
  }
}
