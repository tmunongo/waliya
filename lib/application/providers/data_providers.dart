import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data_sources/json_data_source.dart';
import '../../data/models/fidel_set.dart';
import '../../data/models/phrase_item.dart';
import '../../data/models/vocab_item.dart';
import '../../data/repositories/language_data_repository.dart';
import '../../domain/services/challenge_generator.dart';

// Data source provider (singleton)
final jsonDataSourceProvider = Provider<JsonDataSource>((ref) {
  return JsonDataSource();
});

// Repository provider (singleton)
final languageDataRepositoryProvider = Provider<LanguageDataRepository>((ref) {
  final dataSource = ref.watch(jsonDataSourceProvider);
  return LanguageDataRepository(dataSource);
});

// Vocab data provider (loads once, cached)
final vocabDataProvider = FutureProvider<List<VocabItem>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getVocab();
});

// Phrases data provider (loads once, cached)
final phrasesDataProvider = FutureProvider<List<PhraseItem>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getPhrases();
});

// Fidel data provider (loads once, cached)
final fidelDataProvider = FutureProvider<List<FidelSet>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getFidel();
});

// Combined language items provider (vocab + phrases)
final allLanguageItemsProvider = FutureProvider<List<dynamic>>((ref) async {
  final vocab = await ref.watch(vocabDataProvider.future);
  final phrases = await ref.watch(phrasesDataProvider.future);

  return [...vocab, ...phrases];
});

final challengeGeneratorProvider = Provider<ChallengeGenerator>((ref) {
  return ChallengeGenerator();
});