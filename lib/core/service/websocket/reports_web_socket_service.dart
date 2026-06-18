import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as ws_status;

import '../network/endpoints.dart';

part 'part/ws_types.dart';

/// Manages a single WebSocket connection to the reports endpoint with
/// exponential backoff reconnection and ping heartbeats.
class ReportsWebSocketService {
  ReportsWebSocketService();

  static const Duration _pingInterval = Duration(seconds: 25);
  static const Duration _baseBackoff = Duration(seconds: 1);
  static const Duration _maxBackoff = Duration(seconds: 30);

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _channelSub;
  Timer? _pingTimer;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  bool _stopped = false;

  final _eventController = StreamController<ReportWsEvent>.broadcast();
  final _globalEventController =
      StreamController<ReportWsEvent>.broadcast();
  final _stateController =
      StreamController<WsConnectionState>.broadcast();

  Stream<ReportWsEvent> get events => _eventController.stream;
  Stream<ReportWsEvent> get globalEvents => _globalEventController.stream;
  Stream<WsConnectionState> get connectionState =>
      _stateController.stream;
  WsConnectionState _state = WsConnectionState.idle;
  WsConnectionState get currentState => _state;

  void _setState(WsConnectionState newState) {
    _state = newState;
    if (!_stateController.isClosed) {
      _stateController.add(newState);
    }
  }

  Future<void> connect() async {
    if (_channel != null &&
        (_state == WsConnectionState.connected ||
            _state == WsConnectionState.connecting)) {
      return;
    }
    _stopped = false;
    await _open();
  }

  Future<void> _open() async {
    if (_stopped) return;
    _setState(WsConnectionState.connecting);

    final uri = Uri.parse('${Endpoints.wsBase}${Endpoints.reportsWs}');
    try {
      final channel = WebSocketChannel.connect(uri);
      _channel = channel;
      _setState(WsConnectionState.connected);
      _reconnectAttempts = 0;

      _channelSub = channel.stream.listen(
        _onMessage,
        onDone: _onClose,
        onError: _onError,
        cancelOnError: true,
      );

      _startPing();
    } catch (e) {
      developer.log('WS connect error: $e', name: 'ReportsWebSocket');
      _scheduleReconnect();
    }
  }

  void _onMessage(dynamic raw) {
    if (raw is String && raw == 'ping') {
      _safeSend('pong');
      return;
    }
    if (raw is! String) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        final event = ReportWsEvent.fromJson(decoded);
        if (!_eventController.isClosed) {
          _eventController.add(event);
        }
        if (event.reportId == null &&
            !_globalEventController.isClosed &&
            !_isReportScopedType(event.type)) {
          _globalEventController.add(event);
        }
      }
    } catch (e) {
      developer.log('WS decode error: $e', name: 'ReportsWebSocket');
    }
  }

  void _onClose() {
    _stopPing();
    _setState(WsConnectionState.disconnected);
    _scheduleReconnect();
  }

  void _onError(Object error) {
    developer.log('WS error: $error', name: 'ReportsWebSocket');
    _stopPing();
    _setState(WsConnectionState.error);
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_stopped) return;
    if (_reconnectTimer != null) return;
    _reconnectAttempts += 1;
    final delayMs = math.min(
      _maxBackoff.inMilliseconds,
      _baseBackoff.inMilliseconds * math.pow(2, _reconnectAttempts - 1).toInt(),
    );
    _reconnectTimer = Timer(
      Duration(milliseconds: delayMs),
      () {
        _reconnectTimer = null;
        _open();
      },
    );
  }

  void _startPing() {
    _stopPing();
    _pingTimer = Timer.periodic(_pingInterval, (_) => _safeSend('ping'));
  }

  void _stopPing() {
    _pingTimer?.cancel();
    _pingTimer = null;
  }

  void _safeSend(String text) {
    final ch = _channel;
    if (ch == null) return;
    try {
      ch.sink.add(text);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('WS send failed: $e');
      }
    }
  }

  Future<void> disconnect() async {
    _stopped = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _stopPing();
    await _channelSub?.cancel();
    _channelSub = null;
    try {
      await _channel?.sink.close(ws_status.normalClosure);
    } catch (_) {}
    _channel = null;
    _setState(WsConnectionState.idle);
  }

  static bool _isReportScopedType(String type) {
    return type.startsWith('report_');
  }

  Future<void> dispose() async {
    await disconnect();
    await _eventController.close();
    await _globalEventController.close();
    await _stateController.close();
  }
}

final reportsWebSocketServiceProvider =
    Provider<ReportsWebSocketService>((ref) {
  final service = ReportsWebSocketService();
  ref.onDispose(service.dispose);
  return service;
});
