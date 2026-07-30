import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../config/startup_status.dart';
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
  static const _voices = [
    'Ara - British Female',
    'Eve - Soothing Female',
    'Ron - British Male',
    'Clara - Melodious Listener',
  ];
  static const _times = ['Morning', 'Afternoon', 'Night'];
  static const _comfortOptions = ['Self', 'Mom', 'Dad', 'Best Friend', 'Partner', 'Sibling', 'Mentor', 'Custom'];

  void _finish() {
    if (_reminders.isEmpty) _reminders.add('Morning');
    final prefs = AIPreferences(
      companionStyle: _style,
      voice: _voice.split(' - ').first,
      reminderTimes: _reminders.toList(),
      memoryEnabled: _memory,
      notificationsEnabled: _notifications,
      comfortVoice: _comfortVoice,
      comfortVoiceCustomName: _comfortVoice == 'Custom' ? _customNameCtrl.text.trim() : null,
    );
    if (AppStartupStatus.hiveReady && Hive.isBoxOpen('user_prefs')) {
      Hive.box('user_prefs').put('ai_preferences', prefs.toJson());
    }
    context.go('/home');
  }

  @override
  void dispose() {
    _customNameCtrl.dispose();
    super.dispose();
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
              Text('Hi there!', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text("Let's personalize your experience", style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 28),
              Text('Choose Companion Style', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: _styles.map((style) => ChoiceChip(
                      label: Text(style),
                      selected: _style == style,
                      onSelected: (_) => setState(() => _style = style),
                    )).toList(),
              ),
              const SizedBox(height: 24),
              Text('Voice', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              RadioGroup<String>(
                groupValue: _voice,
                onChanged: (value) {
                  if (value != null) setState(() => _voice = value);
                },
                child: Column(
                  children: _voices.map((voice) => RadioListTile<String>(
                        contentPadding: EdgeInsets.zero,
                        title: Text(voice),
                        value: voice,
                      )).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Text('Reminder Time', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: _times.map((time) => FilterChip(
                      label: Text(time),
                      selected: _reminders.contains(time),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _reminders.add(time);
                          } else {
                            _reminders.remove(time);
                          }
                        });
                      },
                    )).toList(),
              ),
              const SizedBox(height: 24),
              Text('A Voice You Trust', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                'When you need comfort, whose words would mean the most to you?',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _comfortOptions.map((option) => ChoiceChip(
                      label: Text(option),
                      selected: _comfortVoice == option,
                      onSelected: (_) => setState(() => _comfortVoice = option),
                    )).toList(),
              ),
              if (_comfortVoice == 'Custom') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _customNameCtrl,
                  decoration: const InputDecoration(labelText: 'Whose voice? (e.g. Grandma, Coach Sam)'),
                ),
              ],
              const SizedBox(height: 24),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable AI Memory'),
                subtitle: const Text('Let CalmBuddy remember context between chats'),
                value: _memory,
                onChanged: (value) => setState(() => _memory = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable Notifications'),
                value: _notifications,
                onChanged: (value) => setState(() => _notifications = value),
              ),
              const SizedBox(height: 28),
              GradientButton(label: 'Finish Setup', onPressed: _finish),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('Skip for now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
