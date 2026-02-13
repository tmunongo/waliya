import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/fidel_set.dart';
import '../models/phrase_item.dart';
import '../models/vocab_item.dart';

class JsonDataSource {
  // Load vocab from assets
  Future<List<VocabItem>> loadVocab() async {
    final jsonString = await rootBundle.loadString('assets/data/vocab.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => VocabItem.fromJson(json)).toList();
  }

  // Load phrases from assets
  Future<List<PhraseItem>> loadPhrases() async {
    final jsonString = await rootBundle.loadString('assets/data/phrases.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => PhraseItem.fromJson(json)).toList();
  }

  // Load fidel sets from assets
  Future<List<FidelSet>> loadFidel() async {
    final jsonString = await rootBundle.loadString('assets/data/fidel.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => FidelSet.fromJson(json)).toList();
  }
}
