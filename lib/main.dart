import 'package:flutter/material.dart';

import 'data/models/vocab_item.dart';

void main() {
  // Test JSON parsing
  final json = {
    "amharic": "ነገ",
    "romanization": "nege",
    "english": "Tomorrow",
    "difficultyLevel": 1,
    "category": "time",
    "orderIndex": 22,
    "conjugations": null,
  };

  final vocab = VocabItem.fromJson(json);
  print('Parsed: ${vocab.english}'); // Should print: Parsed: Tomorrow

  runApp(
    MaterialApp(
      home: Scaffold(body: Center(child: Text('Models work!'))),
    ),
  );
}
