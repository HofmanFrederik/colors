import 'dart:convert';

import 'package:colors/models/html_color.dart';
import 'package:flutter/services.dart';

class ColorService {
  final List<HtmlColor> colors;

  ColorService({required this.colors});

  factory ColorService.fromJson(String json) {
    return ColorService(
      colors: (jsonDecode(json) as List<dynamic>)
          .map((color) => HtmlColor.fromJson(color))
          .toList(),
    );
  }

  static Future<ColorService> fromFile(String path) async {
    final String json = await rootBundle.loadString(path);
    return ColorService.fromJson(json);
  }

  HtmlColor getRandomColor() {
    colors.shuffle();
    return colors.first;
  }
}
