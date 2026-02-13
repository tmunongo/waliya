import '../../domain/entities/progression_state.dart';
import '../data_sources/local_db_source.dart';
import '../models/progression_state_model.dart';

class ProgressionRepository {
  final LocalDbSource _dbSource;

  ProgressionRepository(this._dbSource);

  // Load progression from database
  Future<ProgressionState> load() async {
    final model = _dbSource.getProgression();

    if (model == null) {
      return const ProgressionState(); // Return default
    }

    // Convert model to domain entity
    return ProgressionState(
      highestFloorReached: model.highestFloorReached,
      currentFloor: model.currentFloor,
      totalChallengesCompleted: model.totalChallengesCompleted,
      totalCorrectAnswers: model.totalCorrectAnswers,
      perfectFloorsCount: model.perfectFloorsCount,
      dailyStreak: model.dailyStreak,
      lastPlayedDate: model.lastPlayedDate,
      categoryMastery: model.categoryMastery,
    );
  }

  // Save progression to database
  Future<void> save(ProgressionState state) async {
    final model = ProgressionStateModel(
      highestFloorReached: state.highestFloorReached,
      currentFloor: state.currentFloor,
      totalChallengesCompleted: state.totalChallengesCompleted,
      totalCorrectAnswers: state.totalCorrectAnswers,
      perfectFloorsCount: state.perfectFloorsCount,
      dailyStreak: state.dailyStreak,
      lastPlayedDate: state.lastPlayedDate,
      categoryMastery: state.categoryMastery,
    );

    await _dbSource.saveProgression(model);
  }

  // Clear progression
  Future<void> clear() async {
    await _dbSource.clearProgression();
  }
}
