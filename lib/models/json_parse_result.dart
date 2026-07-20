class JsonParseResult {
  final bool isValid;
  final String output;
  final String? errorMessage;
  final int? line;
  final int? column;

  const JsonParseResult({
    required this.isValid,
    required this.output,
    this.errorMessage,
    this.line,
    this.column,
  });
}
