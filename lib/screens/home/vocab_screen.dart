import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../repositories/vocab_repository.dart';
import '../../theme_provider.dart';

class VocabScreen extends StatefulWidget {
  final String userId;
  const VocabScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<VocabScreen> createState() => _VocabScreenState();
}

class _VocabScreenState extends State<VocabScreen> {
  final VocabRepository _repository = VocabRepository();
  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _addWordCtrl = TextEditingController();
  String _searchQuery = "";
  String _selectedFilter = "Tất cả";
  final List<String> _cefrFilters = ["Tất cả", "A1", "A2", "B1", "B2", "C1", "C2"];
  int _activeTab = 0; // 0: Từ vựng, 1: Chủ đề
  bool _isSaving = false;

  // NFR4
  String _selectedModel = 'llama3';
  final List<Map<String, String>> _availableModels = [
    {'id': 'llama3', 'name': 'Llama 3 (Meta)'},
    {'id': 'gpt-4o', 'name': 'GPT-4o (OpenAI)'},
    {'id': 'gemma2', 'name': 'Gemma 2 (Google)'},
    {'id': 'mistral', 'name': 'Mistral 7B'},
    {'id': 'codellama', 'name': 'Code Llama 34B'},
  ];

  Color _cefrColor(String level) {
    switch (level) {
      case 'A1': return const Color(0xFF58CC02);
      case 'A2': return const Color(0xFF89E219);
      case 'B1': return const Color(0xFF1CB0F6);
      case 'B2': return const Color(0xFFFFC800);
      case 'C1': return const Color(0xFFCE82FF);
      case 'C2': return const Color(0xFFFF4B4B);
      default: return Colors.grey;
    }
  }

  void _showAddWordDialog() {
    _addWordCtrl.clear();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              backgroundColor: context.cardBg,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [context.accentGreen, const Color(0xFF89E219)]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text("MAGIC VOCAB", style: TextStyle(color: context.accentGreen, fontWeight: FontWeight.w800, fontSize: 18)),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Nhập 1 từ tiếng Anh, AI sẽ tự động phân tích IPA, Nghĩa, Loại từ, Ví dụ và CEFR!", style: TextStyle(fontSize: 13, color: context.textSecondary)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _addWordCtrl,
                    style: TextStyle(color: context.textPrimary),
                    decoration: InputDecoration(labelText: "Từ mới", labelStyle: TextStyle(color: context.textHint)),
                    autofocus: true,
                    enabled: !_isSaving,
                  ),
                  if (_isSaving) Padding(padding: const EdgeInsets.only(top: 16.0), child: CircularProgressIndicator(color: context.accentGreen)),
                  if (!_isSaving) ...[
                    const SizedBox(height: 16),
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
                          Expanded(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedModel,
                                isExpanded: true,
                                dropdownColor: context.cardBg,
                                style: TextStyle(color: context.textPrimary, fontSize: 13),
                                items: _availableModels.map((m) => DropdownMenuItem(value: m['id'], child: Text(m['name']!))).toList(),
                                onChanged: (val) => setStateDialog(() => _selectedModel = val!),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                if (!_isSaving) TextButton(onPressed: () => Navigator.pop(context), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
                if (!_isSaving) ElevatedButton(
                  onPressed: () async {
                    if (_addWordCtrl.text.trim().isEmpty) return;
                    setStateDialog(() => _isSaving = true);
                    try {
                      await _repository.processAndSaveVocab(widget.userId, _addWordCtrl.text.trim(), modelName: _selectedModel);
                      if (mounted) { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Phân tích và Lưu thành công!"), backgroundColor: context.accentGreen)); }
                    } catch (e) {
                      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: context.accentRed));
                    } finally {
                      setStateDialog(() => _isSaving = false);
                    }
                  },
                  child: const Text("Lưu vào Sổ tay"),
                ),
              ],
            );
          }
        );
      }
    );
  }

  void _showEditDialog(Vocab v) {
    final wordCtrl = TextEditingController(text: v.word);
    final meaningCtrl = TextEditingController(text: v.meaningVi);
    final exampleCtrl = TextEditingController(text: v.exampleSentence);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text("Sửa từ vựng", style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: wordCtrl, style: TextStyle(color: context.textPrimary), decoration: InputDecoration(labelText: "Từ vựng", labelStyle: TextStyle(color: context.textHint))),
            const SizedBox(height: 8),
            TextField(controller: meaningCtrl, style: TextStyle(color: context.textPrimary), decoration: InputDecoration(labelText: "Nghĩa tiếng Việt", labelStyle: TextStyle(color: context.textHint))),
            const SizedBox(height: 8),
            TextField(controller: exampleCtrl, style: TextStyle(color: context.textPrimary), decoration: InputDecoration(labelText: "Câu ví dụ", labelStyle: TextStyle(color: context.textHint))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Huỷ", style: TextStyle(color: context.textSecondary))),
          ElevatedButton(
            onPressed: () { _repository.editVocab(v.id, wordCtrl.text, meaningCtrl.text, exampleCtrl.text); Navigator.pop(ctx); },
            child: const Text("Lưu"),
          ),
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // Custom Tabs
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: context.cardBgElevated, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _activeTab = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _activeTab == 0 ? context.cardBg : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: _activeTab == 0 ? [const BoxShadow(color: Colors.black12, blurRadius: 4)] : [],
                        ),
                        alignment: Alignment.center,
                        child: Text("📚 Từ vựng", style: TextStyle(fontWeight: _activeTab == 0 ? FontWeight.w800 : FontWeight.w600, color: _activeTab == 0 ? context.accentBlue : context.textSecondary)),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _activeTab = 1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _activeTab == 1 ? context.cardBg : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: _activeTab == 1 ? [const BoxShadow(color: Colors.black12, blurRadius: 4)] : [],
                        ),
                        alignment: Alignment.center,
                        child: Text("📁 Chủ đề", style: TextStyle(fontWeight: _activeTab == 1 ? FontWeight.w800 : FontWeight.w600, color: _activeTab == 1 ? context.accentBlue : context.textSecondary)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (_activeTab == 0) ...[
            // Màn hình 1: Danh sách tổng hợp
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      style: TextStyle(color: context.textPrimary),
                      decoration: InputDecoration(
                        hintText: "Tìm kiếm từ vựng...",
                        prefixIcon: Icon(Icons.search, color: context.textHint),
                        suffixIcon: IconButton(icon: Icon(Icons.clear, color: context.textHint), onPressed: () { _searchCtrl.clear(); setState(() => _searchQuery = ""); }),
                      ),
                      onChanged: (val) => setState(() => _searchQuery = val),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(color: context.accentRed.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
                    child: IconButton(
                      icon: Icon(Icons.delete_sweep_rounded, color: context.accentRed),
                      tooltip: "Xoá toàn bộ",
                      onPressed: () {
                        showDialog(context: context, builder: (ctx) => AlertDialog(
                          backgroundColor: context.cardBg,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                          title: Text("Xác nhận xoá sạch", style: TextStyle(color: context.textPrimary)),
                          content: Text("Dữ liệu sẽ biến mất vĩnh viễn.", style: TextStyle(color: context.textSecondary)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Không xoá")),
                            ElevatedButton(
                              onPressed: () { _repository.clearAllVocabs(); Navigator.pop(ctx); },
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

            // Vocab Filter Chips
            Container(
              height: 44,
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _cefrFilters.length,
                itemBuilder: (ctx, idx) {
                  final filter = _cefrFilters[idx];
                  final isSelected = filter == _selectedFilter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter, style: TextStyle(
                        color: isSelected ? Colors.white : context.textSecondary,
                        fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                      )),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: filter == "Tất cả" ? context.accentBlue : _cefrColor(filter),
                      backgroundColor: context.cardBgElevated,
                      side: BorderSide(color: isSelected ? Colors.transparent : context.borderColor),
                      onSelected: (val) {
                        if (val) setState(() => _selectedFilter = filter);
                      },
                    ),
                  );
                },
              ),
            ),

            // Vocab List
            Expanded(
              child: StreamBuilder<List<Vocab>>(
                stream: _repository.searchVocabularies(widget.userId, _searchQuery),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator(color: context.accentGreen));
                  if (snapshot.hasError) return Center(child: Text("Lỗi: ${snapshot.error}", style: const TextStyle(color: Colors.red)));
                  
                  var vocabs = snapshot.data ?? [];
                  
                  if (_selectedFilter != "Tất cả") {
                    vocabs = vocabs.where((v) => v.cefrLevel == _selectedFilter).toList();
                  }

                  if (vocabs.isEmpty) {
                    return Center(child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.menu_book_rounded, size: 64, color: context.textHint),
                        const SizedBox(height: 16),
                        Text("Sổ tay trống", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.textSecondary)),
                        const SizedBox(height: 8),
                        Text("Bấm nút + để thêm từ mới!", style: TextStyle(color: context.textSecondary)),
                      ],
                    ));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                    itemCount: vocabs.length,
                    itemBuilder: (context, index) {
                      final v = vocabs[index];
                      final cefrColor = _cefrColor(v.cefrLevel);
                      return _buildVocabListItem(v, cefrColor, context);
                    },
                );
              },
            ),
          ),
          ] else ...[
            // Màn hình 2: Phân loại theo Chủ đề
            Expanded(
              child: StreamBuilder<List<Vocab>>(
                stream: _repository.searchVocabularies(widget.userId, ""),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const SizedBox.shrink();
                  
                  final vocabs = snapshot.data!;
                  // Group by topic
                  final Map<String, List<Vocab>> grouped = {};
                  for (var v in vocabs) {
                    if (!grouped.containsKey(v.topic)) grouped[v.topic] = [];
                    grouped[v.topic]!.add(v);
                  }
                  
                  final topics = grouped.keys.toList()..sort();

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      final topicVocabs = grouped[topic]!;
                      
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: context.cardBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: context.borderColor),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            leading: Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(color: context.accentBlue.withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
                              child: Icon(Icons.folder_special_rounded, color: context.accentBlue),
                            ),
                            title: Text(topic, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: context.textPrimary)),
                            subtitle: Text("${topicVocabs.length} từ vựng", style: TextStyle(color: context.textSecondary, fontSize: 13, fontWeight: FontWeight.w600)),
                            iconColor: context.textSecondary,
                            collapsedIconColor: context.textHint,
                            children: [
                              Container(
                                decoration: BoxDecoration(color: context.cardBgElevated, borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20))),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                child: Column(
                                  children: topicVocabs.map((v) => _buildVocabListItem(v, _cefrColor(v.cefrLevel), context, isCompact: true)).toList(),
                                ),
                              )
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
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: const Color(0xFF58CC02).withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: FloatingActionButton.extended(
          onPressed: _showAddWordDialog,
          icon: const Icon(Icons.add_rounded),
          label: const Text("Từ mới", style: TextStyle(fontWeight: FontWeight.w700)),
          backgroundColor: const Color(0xFF58CC02),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }

  Widget _buildVocabListItem(Vocab v, Color cefrColor, BuildContext context, {bool isCompact = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: isCompact ? 8 : 12),
      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(isCompact ? 16 : 20),
        border: Border.all(color: context.borderColor),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Container(
            width: isCompact ? 40 : 48, height: isCompact ? 40 : 48,
            decoration: BoxDecoration(
              color: cefrColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: cefrColor.withOpacity(0.3)),
            ),
            child: Center(child: Text(v.cefrLevel, style: TextStyle(fontWeight: FontWeight.w800, color: cefrColor, fontSize: isCompact ? 12 : 14))),
          ),
          title: Text(v.word, style: TextStyle(fontWeight: FontWeight.w800, fontSize: isCompact ? 16 : 18, color: context.textPrimary)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${v.partOfSpeech} · ${v.ipa}", style: TextStyle(color: context.textSecondary, fontSize: 13)),
                if (!isCompact) ...[
                  const SizedBox(height: 4),
                  Row(children: [
                    Icon(Icons.tag, size: 12, color: context.accentBlue),
                    const SizedBox(width: 4),
                    Text(v.topic, style: TextStyle(color: context.accentBlue, fontSize: 12, fontWeight: FontWeight.w600)),
                  ]),
                ],
              ],
            ),
          ),
          iconColor: context.textSecondary,
          collapsedIconColor: context.textHint,
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: context.cardBgElevated, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nghĩa: ${v.meaningVi}", style: TextStyle(fontSize: 15, color: context.textPrimary)),
                  const SizedBox(height: 10),
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: context.accentGreen.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                      child: Text("Ví dụ", style: TextStyle(fontWeight: FontWeight.w700, color: context.accentGreen, fontSize: 12)),
                    ),
                  ]),
                  const SizedBox(height: 6),
                  Text(v.exampleSentence, style: TextStyle(fontStyle: FontStyle.italic, color: context.textSecondary)),
                  Divider(height: 24, color: context.borderColor),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        icon: Icon(Icons.edit_rounded, size: 16, color: context.accentBlue),
                        label: Text("Sửa", style: TextStyle(color: context.accentBlue)),
                        onPressed: () => _showEditDialog(v),
                      ),
                      TextButton.icon(
                        icon: Icon(Icons.delete_rounded, size: 16, color: context.accentRed),
                        label: Text("Xoá", style: TextStyle(color: context.accentRed)),
                        onPressed: () => _repository.deleteVocab(v.id),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
