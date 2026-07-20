import 'dart:convert';
import '../models/json_parse_result.dart';

class JsonService {
  static JsonParseResult validateAndFormat(String input, {int indentSize = 2}) {
    if (input.trim().isEmpty) {
      return const JsonParseResult(
        isValid: true,
        output: '',
      );
    }

    try {
      final decoded = json.decode(input);
      final formatted = JsonEncoder.withIndent(' ' * indentSize).convert(decoded);
      return JsonParseResult(
        isValid: true,
        output: formatted,
      );
    } on FormatException catch (e) {
      final errorPos = _getErrorPosition(input, e.offset ?? 0);
      return JsonParseResult(
        isValid: false,
        output: '',
        errorMessage: e.message,
        line: errorPos.line,
        column: errorPos.column,
      );
    } catch (e) {
      return JsonParseResult(
        isValid: false,
        output: '',
        errorMessage: e.toString(),
      );
    }
  }

  static JsonParseResult validateAndMinify(String input) {
    if (input.trim().isEmpty) {
      return const JsonParseResult(
        isValid: true,
        output: '',
      );
    }

    try {
      final decoded = json.decode(input);
      final minified = json.encode(decoded);
      return JsonParseResult(
        isValid: true,
        output: minified,
      );
    } on FormatException catch (e) {
      final errorPos = _getErrorPosition(input, e.offset ?? 0);
      return JsonParseResult(
        isValid: false,
        output: '',
        errorMessage: e.message,
        line: errorPos.line,
        column: errorPos.column,
      );
    } catch (e) {
      return JsonParseResult(
        isValid: false,
        output: '',
        errorMessage: e.toString(),
      );
    }
  }

  static _ErrorPosition _getErrorPosition(String source, int offset) {
    int line = 1;
    int column = 1;
    final safeOffset = offset.clamp(0, source.length);

    for (int i = 0; i < safeOffset; i++) {
      if (source[i] == '\n') {
        line++;
        column = 1;
      } else {
        column++;
      }
    }

    return _ErrorPosition(line, column);
  }
}

class _ErrorPosition {
  final int line;
  final int column;
  _ErrorPosition(this.line, this.column);
}
