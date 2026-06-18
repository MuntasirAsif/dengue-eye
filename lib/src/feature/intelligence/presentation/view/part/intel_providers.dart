part of '../intelligence_screen.dart';

final _analysisLatestProvider =
    FutureProvider.autoDispose<AnalysisAudioItem?>((ref) async {
  final repo = ref.watch(intelligenceRepositoryProvider);
  return repo.fetchLatestAnalysisAudio();
});

final _newsProvider = FutureProvider.autoDispose<List<NewsItem>>((ref) async {
  final repo = ref.watch(intelligenceRepositoryProvider);
  return repo.fetchNews(limit: 20);
});

final _aiSuggestedCampaignsProvider =
    FutureProvider.autoDispose<List<CampaignSuggestion>>((ref) async {
  final repo = ref.watch(campaignsRepositoryProvider);
  final raw = await repo.fetchCampaignSuggestions(limit: 20);
  return raw.map(CampaignSuggestion.fromJson).toList();
});

final _communityCampaignsProvider =
    FutureProvider.autoDispose<List<CampaignSuggestion>>((ref) async {
  final repo = ref.watch(intelligenceRepositoryProvider);
  return repo.fetchCampaignSuggestions(limit: 20);
});

final _alertsProvider =
    FutureProvider.autoDispose<List<AlertItem>>((ref) async {
  final repo = ref.watch(intelligenceRepositoryProvider);
  return repo.fetchAlerts();
});

class AudioPlayerState {
  final String? playingUrl;
  final bool isPlaying;
  final Duration position;
  final Duration duration;

  const AudioPlayerState({
    this.playingUrl,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
  });
}

class _AudioPlayerNotifier extends StateNotifier<AudioPlayerState> {
  final AudioPlayer _audio = AudioPlayer();

  _AudioPlayerNotifier() : super(const AudioPlayerState()) {
    _audio.onDurationChanged.listen((d) {
      state = AudioPlayerState(
        playingUrl: state.playingUrl,
        isPlaying: state.isPlaying,
        position: state.position,
        duration: d,
      );
    });
    _audio.onPositionChanged.listen((p) {
      state = AudioPlayerState(
        playingUrl: state.playingUrl,
        isPlaying: state.isPlaying,
        position: p,
        duration: state.duration,
      );
    });
    _audio.onPlayerComplete.listen((_) {
      state = const AudioPlayerState();
    });
  }

  @override
  void dispose() {
    _audio.dispose();
    super.dispose();
  }

  Future<void> togglePlay(String? rawUrl) async {
    final url = MediaUrlResolver.resolve(rawUrl);
    if (url == null) return;
    if (state.playingUrl == url && state.isPlaying) {
      await _audio.pause();
      state = AudioPlayerState(playingUrl: state.playingUrl, isPlaying: false);
      return;
    }
    try {
      await _audio.stop();
      await _audio.play(UrlSource(url));
      state = AudioPlayerState(playingUrl: url, isPlaying: true);
    } catch (_) {}
  }

  Future<void> seekTo(Duration pos) async {
    await _audio.seek(pos);
    state = AudioPlayerState(
      playingUrl: state.playingUrl,
      isPlaying: state.isPlaying,
      position: pos,
      duration: state.duration,
    );
  }
}

final audioPlayerProvider =
    StateNotifierProvider.autoDispose<_AudioPlayerNotifier, AudioPlayerState>(
        (ref) => _AudioPlayerNotifier());

final _convertingProvider =
    StateProvider.autoDispose.family<bool, String>((ref, id) => false);
