import '../data_sources/json_data_source.dart';
import '../models/fidel_set.dart';
import '../models/phrase_item.dart';
import '../models/vocab_item.dart';

class LanguageDataRepository {
  final JsonDataSource _dataSource;

  LanguageDataRepository(this._dataSource);

  // Cached data (loaded once)
  List<VocabItem>? _vocabCache;
  List<PhraseItem>? _phrasesCache;
  List<FidelSet>? _fidelCache;

  // Get all vocab items
  Future<List<VocabItem>> getVocab() async {
    _vocabCache ??= await _dataSource.loadVocab();
    return _vocabCache!;
  }

  // Get all phrases
  Future<List<PhraseItem>> getPhrases() async {
    _phrasesCache ??= await _dataSource.loadPhrases();
    return _phrasesCache!;
  }

  // Get all fidel sets
  Future<List<FidelSet>> getFidel() async {
    _fidelCache ??= await _dataSource.loadFidel();
    return _fidelCache!;
  }

  // Get vocab by difficulty
  Future<List<VocabItem>> getVocabByDifficulty(int level) async {
    final vocab = await getVocab();
    return vocab.where((v) => v.difficultyLevel == level).toList();
  }

  // Get vocab by category
  Future<List<VocabItem>> getVocabByCategory(String category) async {
    final vocab = await getVocab();
    return vocab.where((v) => v.category == category).toList();
  }

  // Get phrases by difficulty
  Future<List<PhraseItem>> getPhrasesByDifficulty(int level) async {
    final phrases = await getPhrases();
    return phrases.where((p) => p.difficultyLevel == level).toList();
  }

  // Get specific fidel set by base character
  Future<FidelSet?> getFidelByBase(String base) async {
    final fidel = await getFidel();
    try {
      return fidel.firstWhere((f) => f.base == base);
    } catch (e) {
      return null;
    }
  }
}
