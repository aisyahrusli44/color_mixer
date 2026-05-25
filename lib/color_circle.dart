import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final int red;
  final int green;
  final int blue;

  const ColorCircle({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        constraints: const BoxConstraints(
          maxWidth: 300,
          maxHeight: 300,
          minWidth: 150,
          minHeight: 150,
        ),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: Color.fromRGBO(red, green, blue, 1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Color.fromRGBO(red, green, blue, 0.3),
                  blurRadius: 30,
                  spreadRadius: 15,
                ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'RGB($red, $green, $blue)',
                    style: TextStyle(
                      fontSize: 16,  // Reduced from 18
                      fontWeight: FontWeight.bold,
                      color: _getTextColor(),
                    ),
                  ),
                  const SizedBox(height: 4),  // Reduced from 8
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,  // Reduced from 12
                      vertical: 2,   // Reduced from 4
                    ),
                    decoration: BoxDecoration(
                      color: _getTextColor().withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _getHexColor(),
                      style: TextStyle(
                        fontSize: 12,  // Reduced from 14
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w500,
                        color: _getTextColor(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getTextColor() {
    double luminance = (0.299 * red + 0.587 * green + 0.114 * blue) / 255;
    return luminance > 0.5 ? Colors.black87 : Colors.white;
  }

  String _getHexColor() {
    return '#${red.toRadixString(16).padLeft(2, '0')}'
        '${green.toRadixString(16).padLeft(2, '0')}'
        '${blue.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }
}