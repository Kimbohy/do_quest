import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quest.dart';
import '../providers/quest_provider.dart';
import '../theme/pixel_theme.dart';
import '../widgets/pixel_widgets.dart';

class EditQuestScreen extends ConsumerStatefulWidget {
  final Quest quest;

  const EditQuestScreen({super.key, required this.quest});

  @override
  ConsumerState<EditQuestScreen> createState() => _EditQuestScreenState();
}

class _EditQuestScreenState extends ConsumerState<EditQuestScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late QuestDifficulty _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.quest.title);
    _descriptionController = TextEditingController(
      text: widget.quest.description,
    );
    _selectedDifficulty = widget.quest.difficulty;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EDIT QUEST'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PixelCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QUEST TITLE',
                      style: PixelTheme.pixelText(
                        fontSize: 10,
                        color: PixelTheme.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _titleController,
                      style: PixelTheme.pixelText(fontSize: 9),
                      decoration: const InputDecoration(
                        hintText: 'Enter quest title',
                        contentPadding: EdgeInsets.all(12),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Title required';
                        }
                        return null;
                      },
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PixelCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DESCRIPTION',
                      style: PixelTheme.pixelText(
                        fontSize: 10,
                        color: PixelTheme.accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _descriptionController,
                      style: PixelTheme.pixelText(fontSize: 8),
                      decoration: const InputDecoration(
                        hintText: 'Enter quest details',
                        contentPadding: EdgeInsets.all(12),
                      ),
                      maxLines: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PixelCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DIFFICULTY',
                      style: PixelTheme.pixelText(
                        fontSize: 10,
                        color: PixelTheme.accent,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...QuestDifficulty.values.map((difficulty) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          onTap: () =>
                              setState(() => _selectedDifficulty = difficulty),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: PixelTheme.pixelBorder(
                              color: _selectedDifficulty == difficulty
                                  ? difficulty.color.withValues(alpha: 0.3)
                                  : PixelTheme.surfaceLight,
                              borderColor: _selectedDifficulty == difficulty
                                  ? difficulty.color
                                  : PixelTheme.surfaceLight,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _selectedDifficulty == difficulty
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: difficulty.color,
                                  size: 16,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        difficulty.label.toUpperCase(),
                                        style: PixelTheme.pixelText(
                                          fontSize: 9,
                                          color: difficulty.color,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            size: 10,
                                            color: PixelTheme.accent,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '+${difficulty.exp} EXP',
                                            style: PixelTheme.pixelText(
                                              fontSize: 7,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Icon(
                                            Icons.monetization_on,
                                            size: 10,
                                            color: PixelTheme.gold,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '+${difficulty.gold} GOLD',
                                            style: PixelTheme.pixelText(
                                              fontSize: 7,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              PixelButton(
                text: 'SAVE CHANGES',
                onPressed: _saveQuest,
                icon: Icons.save,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveQuest() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedQuest = widget.quest.copyWith(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      difficulty: _selectedDifficulty,
    );

    await ref.read(questListProvider.notifier).updateQuest(updatedQuest);

    if (mounted) {
      Navigator.of(context).pop();
    }
  }
}
