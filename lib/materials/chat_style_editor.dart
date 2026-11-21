import 'package:chatia_proj/materials/streaming_markup_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

/// Default chat text style values used by the VN chat boxes when the database
/// has no custom value saved. They match what the chatboxes rendered before
/// this customization existed.
const Color kDefaultChatBaseTextColor = Color(0xFFFFFFFF);
const Color kDefaultChatQuoteTextColor = Color(0xFF35A4FF);
const Color kDefaultChatAsteriskTextColor = Color(0xFFB4B4B4);
const double kDefaultChatFontSize = 16.0;

/// Sample text shown in the style editor preview. It contains base text, a
/// quoted segment and an asterisk-formatted segment so all three colors and
/// the font size can be seen at once.
const String _kSampleText =
    'She said "Hello there!" *in a soft voice* and smiled.';

/// Opens the chat text style editor. [initialStyle] provides the current
/// colors/font size (null fields resolve to the defaults). Returns the chosen
/// style when the user taps Save, or null when the dialog is cancelled.
Future<CustomTextStyle?> showChatStyleEditor(
  BuildContext context, {
  required CustomTextStyle initialStyle,
}) {
  return showDialog<CustomTextStyle>(
    context: context,
    builder: (context) {
      return ChatStyleEditorDialog(initialStyle: initialStyle);
    },
  );
}

class ChatStyleEditorDialog extends StatefulWidget {
  final CustomTextStyle initialStyle;

  const ChatStyleEditorDialog({super.key, required this.initialStyle});

  @override
  State<ChatStyleEditorDialog> createState() => _ChatStyleEditorDialogState();
}

class _ChatStyleEditorDialogState extends State<ChatStyleEditorDialog> {
  late Color _baseTextColor;
  late Color _quoteTextColor;
  late Color _asteriskTextColor;
  late double _fontSize;

  @override
  void initState() {
    super.initState();
    _baseTextColor = widget.initialStyle.baseTextColor ?? kDefaultChatBaseTextColor;
    _quoteTextColor = widget.initialStyle.quotedTextColor ?? kDefaultChatQuoteTextColor;
    _asteriskTextColor = widget.initialStyle.asteriskTextColor ?? kDefaultChatAsteriskTextColor;
    _fontSize = widget.initialStyle.fontSize ?? kDefaultChatFontSize;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480, maxHeight: 600),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Chat Text Style',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              //Live preview with base/quote/asterisk text, updated in real time.
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: StreamingMarkdownText(
                  text: _kSampleText,
                  customStyle: CustomTextStyle(
                    baseTextColor: _baseTextColor,
                    quotedTextColor: _quoteTextColor,
                    asteriskTextColor: _asteriskTextColor,
                  ),
                  style: TextStyle(height: 1.4, fontSize: _fontSize),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildColorPickerCard(
                        title: 'Base Text Color',
                        color: _baseTextColor,
                        onChanged: (c) => setState(() => _baseTextColor = c),
                      ),
                      _buildColorPickerCard(
                        title: 'Quote Text Color',
                        color: _quoteTextColor,
                        onChanged: (c) => setState(() => _quoteTextColor = c),
                      ),
                      _buildColorPickerCard(
                        title: 'Asterisk Text Color',
                        color: _asteriskTextColor,
                        onChanged: (c) => setState(() => _asteriskTextColor = c),
                      ),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Font Size: ${_fontSize.round()}',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              Slider(
                                value: _fontSize,
                                min: 12,
                                max: 22,
                                divisions: 10,
                                label: _fontSize.round().toString(),
                                onChanged: (v) => setState(() => _fontSize = v),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                        CustomTextStyle(
                          baseTextColor: _baseTextColor,
                          quotedTextColor: _quoteTextColor,
                          asteriskTextColor: _asteriskTextColor,
                          fontSize: _fontSize,
                        ),
                      );
                    },
                    child: const Text('Save'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorPickerCard({
    required String title,
    required Color color,
    required ValueChanged<Color> onChanged,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            HueRingPicker(
              pickerColor: color,
              onColorChanged: onChanged,
              colorPickerHeight: 140,
              displayThumbColor: true,
              enableAlpha: false,
            ),
          ],
        ),
      ),
    );
  }
}

