import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_app/pages/home_page.dart';

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  _MyFormState createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  late final List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(4, (_) => TextEditingController());
  
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _finish() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (index) {
        return Container(
          width: size.width * 0.18,
          height: size.width * 0.18,
          padding: EdgeInsets.only(left: size.width * 0.07),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 2),
                blurRadius: 3,
                color: Colors.black.withValues(alpha: 0.15),
              ),
            ],
          ),
          child: TextField(
            controller: _controllers[index],
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: GoogleFonts.sora(
              fontSize: size.width > 600 ? 28 : 22,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              counterText: "",
              border: InputBorder.none,
              hintText: "0",
              hintStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: size.width > 600 ? 22 : 18,
                color: Colors.black.withValues(alpha: 0.4),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index + 1 < 4) {
                FocusScope.of(context).nextFocus();
              } else if (index == 3 && value.isNotEmpty) {
                _finish();
              }
            },
          ),
        );
      }),
    );
  }
}
