import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/json_parse_result.dart';
import '../services/json_service.dart';
import '../theme/app_theme.dart';
import '../widgets/json_toolbar.dart';
import '../widgets/status_banner.dart';

class JsonEditorScreen extends StatefulWidget {
  const JsonEditorScreen({super.key});

  @override
  State<JsonEditorScreen> createState() => _JsonEditorScreenState();
}

class _JsonEditorScreenState extends State<JsonEditorScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();
  JsonParseResult? _validationResult;

  static const String _sampleJson = '''{
  "appName": "PomoFlow",
  "version": 1.0,
  "features": [
    "Pomodoro Timer",
    "Custom Durations",
    "MVVM Architecture"
  ],
  "active": true,
  "developer": {
    "name": "Developer",
    "repo": "https://github.com/JAIN2309/pomoflow-timer"
  }
}''';

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  void _formatJson(int indentSize) {
    final input = _inputController.text;
    final result = JsonService.validateAndFormat(input, indentSize: indentSize);
    setState(() {
      _validationResult = result;
      if (result.isValid) {
        _outputController.text = result.output;
      } else {
        _outputController.text = '';
      }
    });
  }

  void _minifyJson() {
    final input = _inputController.text;
    final result = JsonService.validateAndMinify(input);
    setState(() {
      _validationResult = result;
      if (result.isValid) {
        _outputController.text = result.output;
      } else {
        _outputController.text = '';
      }
    });
  }

  void _clearEditors() {
    _inputController.clear();
    _outputController.clear();
    setState(() {
      _validationResult = null;
    });
  }

  void _injectSample() {
    _inputController.text = _sampleJson;
    _formatJson(2);
  }

  void _copyToClipboard() {
    if (_outputController.text.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: _outputController.text)).then((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Color(0xFF121212), size: 20),
                SizedBox(width: 8),
                Text(
                  'Copied output to clipboard!',
                  style: TextStyle(
                    color: Color(0xFF121212),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.successAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.data_object_rounded, color: AppTheme.successAccent),
            SizedBox(width: 10),
            Text(
              'JSON FORMATTER & VALIDATOR',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              JsonToolbar(
                onFormat2Spaces: () => _formatJson(2),
                onFormat4Spaces: () => _formatJson(4),
                onMinify: _minifyJson,
                onClear: _clearEditors,
                onInjectSample: _injectSample,
                onCopyOutput: _copyToClipboard,
                hasOutput: _outputController.text.isNotEmpty,
              ),
              const SizedBox(height: 12),
              StatusBanner(result: _validationResult),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 800) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _buildEditorCard(
                              title: 'INPUT JSON',
                              controller: _inputController,
                              isReadOnly: false,
                              hintText: 'Paste or type raw JSON here...',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildEditorCard(
                              title: 'FORMATTED OUTPUT',
                              controller: _outputController,
                              isReadOnly: true,
                              hintText: 'Validated and formatted JSON output will appear here...',
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _buildEditorCard(
                              title: 'INPUT JSON',
                              controller: _inputController,
                              isReadOnly: false,
                              hintText: 'Paste or type raw JSON here...',
                            ),
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: _buildEditorCard(
                              title: 'FORMATTED OUTPUT',
                              controller: _outputController,
                              isReadOnly: true,
                              hintText: 'Formatted output will appear here...',
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditorCard({
    required String title,
    required TextEditingController controller,
    required bool isReadOnly,
    required String hintText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
                color: Colors.white70,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: controller,
                readOnly: isReadOnly,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                style: AppTheme.monospaceStyle,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 14,
                    color: Colors.white30,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
