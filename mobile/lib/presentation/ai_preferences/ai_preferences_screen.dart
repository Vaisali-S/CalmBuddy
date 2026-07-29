import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/models/ai_preferences.dart';

class AIPreferencesScreen extends StatefulWidget {
  const AIPreferencesScreen({super.key});
  @override
  State<AIPreferencesScreen> createState() => _AIPreferencesScreenState();
}

class _AIPreferencesScreenState extends State<AIPreferencesScreen> {
  String _style = 'Supportive';
  String _voice = 'Ara';
  final Set<String> _reminders = {'Morning'};
  bool _memory = true;
  bool _notifications = true;
  String _comfortVoice = 'Self';
  final _customNameCtrl = TextEditingController();

  static const _styles = ['Motivational', 'Supportive', 'Friendly'];
  static const _voices = ['Ara — British Female', 'Eve — Soothing Female', 'Ron — British Male', 'Clara — Melodious Listener'];
  static const _times = ['Morning', 'Afternoon', 'Night'];
  static const _comfortOptions = ['Self', 'Mom', 'Dad', 'Best Friend', 'Partner', 'Sibling', 'Mentor', 'Custom'];

  void _finish() {
    final prefs = AIPreferences(
      companionStyle: _style,
      voice: _voice.split(' —').first,
      reminderTimes: _reminders.toList(),
      memoryEnabled: _memory,
      notificationsEnabled: _notifications,
      comfortVoice: _comfortVoice,
      comfortVoiceCustomName: _comfortVoice == 'Custom' ? _customNameCtrl.text.trim() : null,
    );
    Hive.box('user_prefs').put('ai_preferences', prefs.toJson());
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hi there! 👋', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text("Let's personalize your experience", style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 28),

              Text('Choose Companion Style', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Wrap(spacing: 10, children: _styles.map((s) => ChoiceChip(
                label: Text(s),
                selected: _style == s,
                onSelected: (_) => setState(() => _style = s),
              )).toList()),

              const SizedBox(height: 24),
              Text('Voice', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              ..._voices.map((v) => RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: Text(v),
                    value: v,
                    groupValue: _voice,
                    onChanged: (val) => setState(() => _voice = val!),
                  )),

              const SizedBox(height: 24),
              Text('Reminder Time', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Wrap(spacing: 10, children: _times.map((t) => FilterChip(
                label: Text(t),
                selected: _reminders.contains(t),
                onSelected: (sel) => setState(() => sel ? _reminders.add(t) : _reminders.remove(t)),
              )).toList()),

              const SizedBox(height: 24),
              // "A Voice You Trust" — comfort message persona
              Text('A Voice You Trust', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                "When you need comfort, whose words would mean the most to you?",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              Wrap(spacing: 10, runSpacing: 10, children: _comfortOptions.map((o) => ChoiceChip(
                label: Text(o),
                selected: _comfortVoice == o,
                onSelected: (_) => setState(() => _comfortVoice = o),
              )).toList()),
              if (_comfortVoice == 'Custom') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _customNameCtrl,
                  decoration: const InputDecoration(labelText: "Whose voice? (e.g. Grandma, Coach Sam)"),
                ),
              ],

              const SizedBox(height: 24),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable AI Memory'),
                subtitle: const Text('Let CalmBuddy remember context between chats'),
                value: _memory,
                onChanged: (v) => setState(() => _memory = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable Notifications'),
                value: _notifications,
                onChanged: (v) => setState(() => _notifications = v),
              ),

              const SizedBox(height: 28),
              GradientButton(label: 'Finish Setup', onPressed: _finish),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('Skip for now >>'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}