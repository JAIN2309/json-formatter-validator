import 'package:flutter/material.dart';

class JsonToolbar extends StatelessWidget {
  final VoidCallback onFormat2Spaces;
  final VoidCallback onFormat4Spaces;
  final VoidCallback onMinify;
  final VoidCallback onClear;
  final VoidCallback onInjectSample;
  final VoidCallback onCopyOutput;
  final bool hasOutput;

  const JsonToolbar({
    super.key,
    required this.onFormat2Spaces,
    required this.onFormat4Spaces,
    required this.onMinify,
    required this.onClear,
    required this.onInjectSample,
    required this.onCopyOutput,
    required this.hasOutput,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            PopupMenuButton<int>(
              tooltip: 'Format JSON',
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.format_align_left_rounded, size: 18, color: Color(0xFF00B0FF)),
                    SizedBox(width: 6),
                    Text('Format', style: TextStyle(fontSize: 14, color: Color(0xFF00B0FF), fontWeight: FontWeight.bold)),
                    Icon(Icons.arrow_drop_down, size: 18, color: Color(0xFF00B0FF)),
                  ],
                ),
              ),
              onSelected: (value) {
                if (value == 2) {
                  onFormat2Spaces();
                } else if (value == 4) {
                  onFormat4Spaces();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 2,
                  child: Text('2-space Indent'),
                ),
                const PopupMenuItem(
                  value: 4,
                  child: Text('4-space Indent'),
                ),
              ],
            ),
            const SizedBox(width: 8),
            _buildButton(
              icon: Icons.compress_rounded,
              label: 'Minify',
              onPressed: onMinify,
              tooltip: 'Minify JSON (Compact)',
            ),
            const SizedBox(width: 8),
            _buildButton(
              icon: Icons.code_rounded,
              label: 'Sample JSON',
              onPressed: onInjectSample,
              tooltip: 'Load Sample JSON data',
            ),
            const SizedBox(width: 8),
            _buildButton(
              icon: Icons.clear_all_rounded,
              label: 'Clear',
              onPressed: onClear,
              tooltip: 'Clear input and output editors',
            ),
            const SizedBox(width: 8),
            Container(
              height: 24,
              width: 1,
              color: Colors.white12,
            ),
            const SizedBox(width: 8),
            _buildButton(
              icon: Icons.copy_rounded,
              label: 'Copy Output',
              onPressed: hasOutput ? onCopyOutput : null,
              tooltip: 'Copy formatted JSON to clipboard',
              color: const Color(0xFF00E676),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    required String tooltip,
    Color? color,
  }) {
    final themeColor = color ?? const Color(0xFF00B0FF);
    return Tooltip(
      message: tooltip,
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: onPressed == null ? Colors.white24 : themeColor,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: onPressed == null ? FontWeight.normal : FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
