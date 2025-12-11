import 'package:flutter/material.dart';

class CalculatorButtons {
  static List<Map<String, dynamic>> buttons(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return [
      {"text": "C", "bgColor": theme.inversePrimary, "textColor": theme.tertiary, "type": "action"},
      {"text": "+/-", "bgColor": theme.inversePrimary, "textColor": theme.tertiary, "type": "action"},
      {"text": "%", "bgColor": theme.inversePrimary, "textColor": theme.tertiary, "type": "action"},
      {"text": "/", "bgColor": theme.secondary, "textColor": theme.tertiary, "type": "operator"},

      {"text": "7", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "8", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "9", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "x", "bgColor": theme.secondary, "textColor": theme.tertiary, "type": "operator"},

      {"text": "4", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "5", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "6", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "-", "bgColor": theme.secondary, "textColor": theme.tertiary, "type": "operator"},

      {"text": "1", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "2", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "3", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "+", "bgColor": theme.secondary, "textColor": theme.tertiary, "type": "operator"},

      {"text": ".", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "0", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "number"},
      {"text": "DEL", "bgColor": theme.primary, "textColor": theme.tertiary, "type": "action"},
      {"text": "=", "bgColor": theme.secondary, "textColor": theme.tertiary, "type": "operator"},
    ];
  }
}
