import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/hydrated_task.dart';
import '../../services/ai_automation_service.dart';
import '../../state/task_repository.dart';

class AiAutomationModal extends ConsumerStatefulWidget {
  final HydratedTask task;
  const AiAutomationModal({super.key, required this.task});

  @override
  ConsumerState<AiAutomationModal> createState() => _AiAutomationModalState();
}

class _AiAutomationModalState extends ConsumerState<AiAutomationModal> {
  final _apiKeyController = TextEditingController();
  final _customPromptController = TextEditingController();
  AiProvider _selectedProvider = AiProvider.gemini;
  bool _isLoading = false;
  String? _blueprint;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _blueprint = widget.task.task.aiAutomationBlueprint;
    _customPromptController.text =
        'Identify repetitive bottlenecks and produce a deployable script, webhook, or agent prompt.';
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    _customPromptController.dispose();
    super.dispose();
  }

  Future<void> _triggerLiveGeneration() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final generatedBlueprint = await AiAutomationService.generateBlueprint(
        taskTitle: widget.task.task.title,
        taskDescription: widget.task.task.description,
        durationValue: widget.task.task.durationValue,
        durationUnit: widget.task.task.durationUnit.name,
        userPrompt: _customPromptController.text.trim(),
        apiKey: _apiKeyController.text.trim(),
        provider: _selectedProvider,
      );

      setState(() {
        _blueprint = generatedBlueprint;
        _isLoading = false;
      });

      await ref.read(taskRepositoryProvider).saveAiBlueprint(widget.task.task.id, generatedBlueprint);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Live AI Blueprint saved to SQLite!')),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF161B2E) : Colors.white;
    final labelColor = isDark ? Colors.white70 : Colors.black87;
    final borderColor = isDark ? Colors.white24 : Colors.grey.shade400;


    return Container(
      padding: EdgeInsets.only(
        top: 24,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24))
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.teal),
                    SizedBox(width: 8),
                    Text('Live AI Automation Workbench', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            Text('Target: "${widget.task.task.title}"', style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w600)),
            const SizedBox(height: 14),
            const Text('Target LLM Endpoint:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 6),
            SegmentedButton<AiProvider>(
              segments: const [
                ButtonSegment(value: AiProvider.gemini, label: Text('Gemini 1.5 Flash'), icon: Icon(Icons.bolt, size: 16)),
                ButtonSegment(value: AiProvider.openai, label: Text('OpenAI 4o-mini'), icon: Icon(Icons.cloud, size: 16)),
              ],
              selected: {_selectedProvider},
              onSelectionChanged: (set) => setState(() => _selectedProvider = set.first),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _apiKeyController,
              decoration: InputDecoration(
                labelText: '${_selectedProvider == AiProvider.gemini ? 'Google AI Studio' : 'OpenAI'} API Key',
                labelStyle: TextStyle(color: labelColor),
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.indigoAccent, width: 1.5),
                ),
                hintText: 'Paste key (Leave blank for offline blueprint)',
                border: const OutlineInputBorder(),
                isDense: true,
                prefixIcon: const Icon(Icons.key, size: 18),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _customPromptController,
              decoration: InputDecoration(
                labelText: 'Architect Directives',
                labelStyle: TextStyle(color: labelColor),
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.indigoAccent, width: 1.5),
                ),
                isDense: true,
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                onPressed: _isLoading ? null : _triggerLiveGeneration,
                icon: _isLoading
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.psychology_outlined),
                label: Text(_isLoading ? 'Synthesizing Architecture via API...' : 'Generate Live Blueprint'),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  border: Border.all(color: Colors.red.shade200)
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red, fontSize: 12))),
                  ],
                ),
              ),
            ],
            if (_blueprint != null) ...[
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Architecture Blueprint (Saved to SQLite):', style: TextStyle(fontWeight: FontWeight.bold)),
                  Icon(Icons.check_circle, color: Colors.teal, size: 16),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24))
                ),
                child: SelectableText(_blueprint!, style: const TextStyle(fontFamily: 'monospace', color: Colors.tealAccent, fontSize: 12, height: 1.4)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}