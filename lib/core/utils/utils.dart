import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

Color strengthenColor(Color color, double factor) {
  int r = ((color.r * 255) * factor).clamp(0, 255).toInt();
  int g = ((color.g * 255) * factor).clamp(0, 255).toInt();
  int b = ((color.b * 255) * factor).clamp(0, 255).toInt();

  return Color.fromARGB((color.a * 255).toInt(), r, g, b);
}

String rgbToHex(Color color) {
  final r = (color.r * 255).toInt();
  final g = (color.g * 255).toInt();
  final b = (color.b * 255).toInt();

  return '${r.toRadixString(16).padLeft(2, '0')}'
      '${g.toRadixString(16).padLeft(2, '0')}'
      '${b.toRadixString(16).padLeft(2, '0')}';
}

Color hexToColor(String hex) {
  return Color(int.parse(hex, radix: 16) + 0xFF000000);
}

Future<Uint8List?> selectImage() async {
  try {
    final xFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (xFile != null) {
      return await xFile.readAsBytes();
    }
    return null;
  } catch (e) {
    return null;
  }
}
