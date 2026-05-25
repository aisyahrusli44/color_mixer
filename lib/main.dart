import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixer());
}

class ColorMixer extends StatefulWidget {
  const ColorMixer({super.key});

  @override
  State<ColorMixer> createState() => _ColorMixerState();
}

class _ColorMixerState extends State<ColorMixer> {
  // RGB values ranging from 0 to 255
  int redValue = 255;
  int greenValue = 128;
  int blueValue = 128;

  // Methods to update RGB values
  void updateRed(int newValue) {
    setState(() {
      redValue = newValue;
    });
  }

  void updateGreen(int newValue) {
    setState(() {
      greenValue = newValue;
    });
  }

  void updateBlue(int newValue) {
    setState(() {
      blueValue = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Mixer',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'RGB Color Mixer',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(  // ← Added this to allow scrolling
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.grey.shade50,
                  Colors.grey.shade200,
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Color Circle - Fixed size instead of Expanded
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          ColorCircle(
                            red: redValue,
                            green: greenValue,
                            blue: blueValue,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    // RGB Sliders
                    Column(
                      children: [
                        ColorValueChanger(
                          colorName: 'Red',
                          colorValue: redValue,
                          onValueChanged: updateRed,
                          sliderColor: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        ColorValueChanger(
                          colorName: 'Green',
                          colorValue: greenValue,
                          onValueChanged: updateGreen,
                          sliderColor: Colors.green,
                        ),
                        const SizedBox(height: 16),
                        ColorValueChanger(
                          colorName: 'Blue',
                          colorValue: blueValue,
                          onValueChanged: updateBlue,
                          sliderColor: Colors.blue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}