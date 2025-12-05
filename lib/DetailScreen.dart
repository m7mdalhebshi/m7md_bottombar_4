import 'package:flutter/material.dart';
import 'list.dart';

class DetailScreen extends StatelessWidget {
  final list item;

  const DetailScreen({super.key, required this.item});

  final Color ghibliBrown = const Color(0xFF8B6E4E);
  final Color ghibliDarkBrown = const Color(0xFF5C4732);
  final Color ghibliLightBeige = const Color(0xFFF2E9D8);
  final Color ghibliCream = const Color(0xFFF7F1E8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ghibliLightBeige,
      appBar: AppBar(
        backgroundColor: ghibliDarkBrown,
        elevation: 0,
        centerTitle: true,
        title: Text(
          item.title,
          style: TextStyle(
            fontSize: 22,
            color: ghibliCream,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                ghibliLightBeige,
                ghibliCream,
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: ghibliBrown.withOpacity(0.3),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Icon(
                  item.icon,
                  size: 100,
                  color: ghibliDarkBrown,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                item.title,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: ghibliDarkBrown,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                item.subtitle,
                style: TextStyle(
                  fontSize: 18,
                  color: ghibliBrown,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
