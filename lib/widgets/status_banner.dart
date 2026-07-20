import 'package:flutter/material.dart';
import '../models/json_parse_result.dart';

class StatusBanner extends StatelessWidget {
  final JsonParseResult? result;

  const StatusBanner({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    if (result == null) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
        child: const Row(
          children: [
            Icon(Icons.info_outline_rounded, color: Colors.white54, size: 20),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Enter JSON in the left panel and click Format or Minify to validate and format.',
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
            ),
          ],
        ),
      );
    }

    final isValid = result!.isValid;
    final accentColor = isValid ? const Color(0xFF00E676) : const Color(0xFFFF5252);
    final icon = isValid ? Icons.check_circle_outline_rounded : Icons.error_outline_rounded;
    
    String message;
    if (isValid) {
      message = 'Valid JSON - Processed successfully.';
    } else {
      final lineStr = result!.line != null ? 'Line ${result!.line}' : '';
      final colStr = result!.column != null ? 'Col ${result!.column}' : '';
      final loc = [lineStr, colStr].where((s) => s.isNotEmpty).join(', ');
      final locationText = loc.isNotEmpty ? '[$loc] ' : '';
      message = 'Invalid JSON: $locationText${result!.errorMessage}';
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: accentColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: accentColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
