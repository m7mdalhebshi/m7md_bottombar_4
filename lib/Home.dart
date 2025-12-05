import 'package:flutter/material.dart';
import 'package:m7md_bottombar_4/SecondPage.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  final Color ghibliBrown = const Color(0xFF8B6E4E);
  final Color ghibliDarkBrown = const Color(0xFF5C4732);
  final Color ghibliLightBeige = const Color(0xFFF2E9D8);
  final Color ghibliCream = const Color(0xFFF7F1E8);

  void _copyText() {
    setState(() {
      _controller2.text = _controller1.text;
    });
  }

  void _goToPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(name: _controller1.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ghibliLightBeige,

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                filled: true,
                fillColor: ghibliCream,
                labelText: 'حط الاسم',
                hintText: 'Mohammad',
                labelStyle: TextStyle(color: ghibliDarkBrown),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ghibliBrown, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ghibliBrown.withOpacity(0.6)),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _controller2,
              readOnly: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: ghibliCream,
                labelText: 'النص المنسوخ',
                labelStyle: TextStyle(color: ghibliDarkBrown),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ghibliBrown, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: ghibliBrown.withOpacity(0.6)),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ghibliBrown,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: _copyText,
              child: const Text(
                'نسخ النص',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ghibliDarkBrown,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: _goToPage,
              child: const Text(
                'اضغط للعرض',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
