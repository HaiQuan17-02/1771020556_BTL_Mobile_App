import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../repositories/grammar_repository.dart';
import '../../theme_provider.dart';

class GrammarScreen extends StatefulWidget {
  final String userId;
  const GrammarScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  final GrammarRepository _repository = GrammarRepository();
  final TextEditingController _textCtrl = TextEditingController();
  bool _isChecking = false;

  // NFR4
  String _selectedModel = 'llama3';
  final List<Map<String, String>> _availableModels = [
    {'id': 'llama3', 'name': 'Llama 3 (Meta)'},
    {'id': 'gpt-4o', 'name': 'GPT-4o (OpenAI)'},
    {'id': 'gemma2', 'name': 'Gemma 2 (Google)'},
    {'id': 'mistral', 'name': 'Mistral 7B'},
    {'id': 'codellama', 'name': 'Code Llama 34B'},
  ];

  void _submitGrammarCheck() async {
    final text = _textCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() => _isChecking = true);
    FocusScope.of(context).unfocus();

    try {
      await _repository.checkGrammar(widget.userId, text, modelName: _selectedModel);
      _textCtrl.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("AI đã phân tích xong!"), backgroundColor: Color(0xFF58CC02)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: const Color(0xFFFF4B4B)));
      }
    } finally {
      if (mounted) setState(() => _isChecking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Input Section
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: context.cardBg,
            border: Border(bottom: BorderSide(color: context.borderColor)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text("Nhập đoạn văn Tiếng Anh:", style: TextStyle(fontWeight: FontWeight.w700, color: context.accentGreen, fontSize: 14)),
              const SizedBox(height: 12),
              TextField(
                controller: _textCtrl,
                maxLines: 4,
                style: TextStyle(color: context.textPrimary),
                decoration: InputDecoration(
                  hintText: "Ví dụ: I goes to school by bus everydays...",
                  hintStyle: TextStyle(color: context.textHint),
                ),
                enabled: !_isChecking,
              ),
              const SizedBox(height: 12),

              // NFR4: Model selector
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: context.borderColor),
                  color: context.cardBgElevated,
                ),
                child: Row(
                  children: [
                    Icon(Icons.smart_toy, color: context.accentBlue, size: 18),
                    const SizedBox(width: 8),
                    Text("Model: ", style: TextStyle(fontWeight: FontWeight.w700, color: context.accentBlue, fontSize: 12)),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedModel,
                          isExpanded: true,
                          dropdownColor: context.cardBg,
                          style: TextStyle(color: context.textPrimary, fontSize: 13),
                          items: _availableModels.map((m) => DropdownMenuItem(value: m['id'], child: Text(m['name']!))).toList(),
                          onChanged: (val) => setState(() => _selectedModel = val!),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Submit button with glow
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: _isChecking ? [] : [BoxShadow(color: const Color(0xFF58CC02).withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: ElevatedButton.icon(
                  onPressed: _isChecking ? null : _submitGrammarCheck,
                  icon: _isChecking
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.spellcheck_rounded),
                  label: Text(_isChecking ? "AI đang chấm điểm..." : "Phân tích Ngữ pháp"),
                ),
              ),
            ],
          ),
        ),

        // History header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Lịch sử phân tích", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: context.textPrimary)),
              Container(
                decoration: BoxDecoration(color: context.accentRed.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: IconButton(
                  icon: Icon(Icons.delete_sweep_rounded, color: context.accentRed, size: 22),
                  tooltip: "Xoá toàn bộ lịch sử",
                  onPressed: () {
                    showDialog(context: context, builder: (ctx) => AlertDialog(
                      backgroundColor: context.cardBg,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      title: Text("Xác nhận xoá", style: TextStyle(color: context.textPrimary)),
                      content: Text("Xoá vĩnh viễn toàn bộ lịch sử chấm điểm?", style: TextStyle(color: context.textSecondary)),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Không xoá")),
                        ElevatedButton(
                          onPressed: () { _repository.clearAllGrammarChecks(); Navigator.pop(ctx); },
                          style: ElevatedButton.styleFrom(backgroundColor: context.accentRed),
                          child: const Text("Xoá sạch"),
                        ),
                      ],
                    ));
                  },
                ),
              ),
            ],
          ),
        ),

        // History List
        Expanded(
          child: StreamBuilder<List<GrammarCheck>>(
            stream: _repository.getGrammarHistory(widget.userId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator(color: context.accentGreen));
              if (snapshot.hasError) return Center(child: Text("Lỗi: ${snapshot.error}", style: const TextStyle(color: Colors.red)));
              
              final history = snapshot.data ?? [];
              if (history.isEmpty) {
                return Center(child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.spellcheck_rounded, size: 64, color: context.textHint),
                    const SizedBox(height: 16),
                    Text("Chưa có lịch sử", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.textSecondary)),
                  ],
                ));
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final item = history[index];
                  
                  // Score-based colors
                  Color scoreColor;
                  IconData scoreIcon;
                  String verdict;
                  if (item.score >= 8) {
                    scoreColor = const Color(0xFF58CC02);
                    scoreIcon = Icons.check_circle_rounded;
                    verdict = "Đạt chuẩn";
                  } else if (item.score >= 5) {
                    scoreColor = const Color(0xFFFFC800);
                    scoreIcon = Icons.warning_rounded;
                    verdict = "Cần cải thiện";
                  } else {
                    scoreColor = const Color(0xFFFF4B4B);
                    scoreIcon = Icons.cancel_rounded;
                    verdict = "Nhiều lỗi";
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: context.cardBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: scoreColor.withOpacity(0.3), width: 1.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Score header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children: [
                                Icon(scoreIcon, color: scoreColor, size: 22),
                                const SizedBox(width: 8),
                                Text(verdict, style: TextStyle(fontWeight: FontWeight.w800, color: scoreColor, fontSize: 14)),
                              ]),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  color: scoreColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text("${item.score}/10", style: TextStyle(color: scoreColor, fontWeight: FontWeight.w900, fontSize: 16)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          
                          // Original text
                          Text("Bản gốc:", style: TextStyle(fontWeight: FontWeight.w600, color: context.textSecondary, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(item.originalText, style: TextStyle(fontSize: 15, color: context.textPrimary)),
                          Divider(height: 24, color: context.borderColor),

                          // Errors
                          if (item.feedbackErrors.isNotEmpty) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: context.accentRed.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.error_outline_rounded, color: context.accentRed, size: 16),
                                  const SizedBox(width: 6),
                                  Text("Lỗi ngữ pháp/Từ vựng", style: TextStyle(fontWeight: FontWeight.w700, color: context.accentRed, fontSize: 12)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...item.feedbackErrors.map((e) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text("$e", style: TextStyle(fontSize: 13, color: context.textPrimary.withOpacity(0.8))),
                            )),
                            const SizedBox(height: 12),
                          ],

                          // Suggestions
                          if (item.feedbackStyleSuggestions.isNotEmpty) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF58CC02).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.lightbulb_outline_rounded, color: Color(0xFFFFC800), size: 16),
                                  SizedBox(width: 6),
                                  Text("Gợi ý cải thiện", style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFFFFC800), fontSize: 12)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...item.feedbackStyleSuggestions.map((e) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text("$e", style: TextStyle(fontStyle: FontStyle.italic, color: context.textSecondary, fontSize: 13)),
                            )),
                          ],

                          Divider(height: 24, color: context.borderColor),
                          
                          // Actions
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton.icon(
                                icon: Icon(Icons.refresh_rounded, size: 16, color: context.accentBlue),
                                label: Text("Thử lại", style: TextStyle(color: context.accentBlue)),
                                onPressed: () => _textCtrl.text = item.originalText,
                              ),
                              TextButton.icon(
                                icon: Icon(Icons.delete_rounded, size: 16, color: context.accentRed),
                                label: Text("Xoá", style: TextStyle(color: context.accentRed)),
                                onPressed: () => _repository.deleteGrammarCheck(item.id),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
