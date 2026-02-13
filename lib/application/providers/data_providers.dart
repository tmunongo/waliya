import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data_sources/json_data_source.dart';
import '../../data/data_sources/local_db_source.dart';
import '../../data/models/fidel_set.dart';
import '../../data/models/phrase_item.dart';
import '../../data/models/vocab_item.dart';
import '../../data/repositories/language_data_repository.dart';
import '../../data/repositories/progression_repository.dart';
import '../../data/repositories/review_state_repository.dart';
import '../../domain/services/challenge_generator.dart';
import '../../domain/services/challenge_generator_service.dart';

// === Data Sources ===

final jsonDataSourceProvider = Provider<JsonDataSource>((ref) {
  return JsonDataSource();
});

final localDbSourceProvider = Provider<LocalDbSource>((ref) {
  return LocalDbSource();
});

// === Repositories ===

final languageDataRepositoryProvider = Provider<LanguageDataRepository>((ref) {
  final dataSource = ref.watch(jsonDataSourceProvider);
  return LanguageDataRepository(dataSource);
});

final reviewStateRepositoryProvider = Provider<ReviewStateRepository>((ref) {
  final dbSource = ref.watch(localDbSourceProvider);
  return ReviewStateRepository(dbSource);
});

final progressionRepositoryProvider = Provider<ProgressionRepository>((ref) {
  final dbSource = ref.watch(localDbSourceProvider);
  return ProgressionRepository(dbSource);
});

// === Language Data Providers ===

final vocabDataProvider = FutureProvider<List<VocabItem>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getVocab();
});

final phrasesDataProvider = FutureProvider<List<PhraseItem>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getPhrases();
});

final fidelDataProvider = FutureProvider<List<FidelSet>>((ref) async {
  final repository = ref.watch(languageDataRepositoryProvider);
  return repository.getFidel();
});

final allLanguageItemsProvider = FutureProvider<List<dynamic>>((ref) async {
  final vocab = await ref.watch(vocabDataProvider.future);
  final phrases = await ref.watch(phrasesDataProvider.future);

  return [...vocab, ...phrases];
});

// === Services ===

final challengeGeneratorProvider = Provider<ChallengeGenerator>((ref) {
  return ChallengeGenerator();
});

final challengeGeneratorServiceProvider = Provider<ChallengeGeneratorService>((
  ref,
) {
  return ChallengeGeneratorService();
});
