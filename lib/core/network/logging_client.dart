import 'dart:developer' as developer;
import 'package:http/http.dart' as http;

/// A logging wrapper for HTTP client that logs all requests and responses.
class LoggingClient extends http.BaseClient {
  final http.Client _inner;
  final bool enabled;

  LoggingClient({http.Client? inner, this.enabled = true})
      : _inner = inner ?? http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (enabled) {
      _logRequest(request);
    }

    final stopwatch = Stopwatch()..start();
    
    try {
      final response = await _inner.send(request);
      stopwatch.stop();
      
      if (enabled) {
        _logResponse(response, stopwatch.elapsedMilliseconds);
      }
      
      return response;
    } catch (e, stackTrace) {
      stopwatch.stop();
      if (enabled) {
        _logError(request, e, stackTrace, stopwatch.elapsedMilliseconds);
      }
      rethrow;
    }
  }

  void _logRequest(http.BaseRequest request) {
    final buffer = StringBuffer();
    buffer.writeln('╔══════════════════════════════════════════════════════════');
    buffer.writeln('║ 🚀 HTTP REQUEST');
    buffer.writeln('╠══════════════════════════════════════════════════════════');
    buffer.writeln('║ Method: ${request.method}');
    buffer.writeln('║ URL: ${request.url}');
    buffer.writeln('║ Headers:');
    request.headers.forEach((key, value) {
      buffer.writeln('║   $key: $value');
    });
    if (request is http.Request && request.body.isNotEmpty) {
      buffer.writeln('║ Body: ${request.body}');
    }
    buffer.writeln('╚══════════════════════════════════════════════════════════');
    
    developer.log(buffer.toString(), name: 'HTTP');
  }

  void _logResponse(http.StreamedResponse response, int durationMs) {
    final statusEmoji = response.statusCode >= 200 && response.statusCode < 300
        ? '✅'
        : '❌';
    
    final buffer = StringBuffer();
    buffer.writeln('╔══════════════════════════════════════════════════════════');
    buffer.writeln('║ $statusEmoji HTTP RESPONSE');
    buffer.writeln('╠══════════════════════════════════════════════════════════');
    buffer.writeln('║ Status: ${response.statusCode} ${response.reasonPhrase}');
    buffer.writeln('║ Duration: ${durationMs}ms');
    buffer.writeln('║ URL: ${response.request?.url}');
    buffer.writeln('║ Headers:');
    response.headers.forEach((key, value) {
      buffer.writeln('║   $key: $value');
    });
    buffer.writeln('╚══════════════════════════════════════════════════════════');
    
    developer.log(buffer.toString(), name: 'HTTP');
  }

  void _logError(
    http.BaseRequest request,
    Object error,
    StackTrace stackTrace,
    int durationMs,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('╔══════════════════════════════════════════════════════════');
    buffer.writeln('║ ❌ HTTP ERROR');
    buffer.writeln('╠══════════════════════════════════════════════════════════');
    buffer.writeln('║ Method: ${request.method}');
    buffer.writeln('║ URL: ${request.url}');
    buffer.writeln('║ Duration: ${durationMs}ms');
    buffer.writeln('║ Error: $error');
    buffer.writeln('║ Stack Trace:');
    buffer.writeln('║ $stackTrace');
    buffer.writeln('╚══════════════════════════════════════════════════════════');
    
    developer.log(buffer.toString(), name: 'HTTP', error: error, stackTrace: stackTrace);
  }

  @override
  void close() {
    _inner.close();
  }
}
