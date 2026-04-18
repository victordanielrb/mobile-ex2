import 'package:flutter/material.dart';

import '../../models/exercise_models.dart';

class FeedbackFormExercisePage extends StatefulWidget {
  const FeedbackFormExercisePage({super.key});

  @override
  State<FeedbackFormExercisePage> createState() =>
      _FeedbackFormExercisePageState();
}

class _FeedbackFormExercisePageState extends State<FeedbackFormExercisePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  FeedbackRating _rating = FeedbackRating.bom;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  String _ratingLabel(FeedbackRating rating) {
    switch (rating) {
      case FeedbackRating.excelente:
        return 'Excelente';
      case FeedbackRating.bom:
        return 'Bom';
      case FeedbackRating.regular:
        return 'Regular';
      case FeedbackRating.ruim:
        return 'Ruim';
    }
  }

  void _sendFeedback() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: const Text('Feedback enviado')));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nome',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Avalie o servico',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          RadioListTile<FeedbackRating>(
            value: FeedbackRating.excelente,
            groupValue: _rating,
            onChanged: (value) => setState(() => _rating = value!),
            title: const Text('Excelente'),
          ),
          RadioListTile<FeedbackRating>(
            value: FeedbackRating.bom,
            groupValue: _rating,
            onChanged: (value) => setState(() => _rating = value!),
            title: const Text('Bom'),
          ),
          RadioListTile<FeedbackRating>(
            value: FeedbackRating.regular,
            groupValue: _rating,
            onChanged: (value) => setState(() => _rating = value!),
            title: const Text('Regular'),
          ),
          RadioListTile<FeedbackRating>(
            value: FeedbackRating.ruim,
            groupValue: _rating,
            onChanged: (value) => setState(() => _rating = value!),
            title: const Text('Ruim'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _commentController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Comentarios',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _sendFeedback,
            child: const Text('Enviar Feedback'),
          ),
        ],
      ),
    );
  }
}

class PreferencesExercisePage extends StatefulWidget {
  const PreferencesExercisePage({super.key});

  @override
  State<PreferencesExercisePage> createState() =>
      _PreferencesExercisePageState();
}

class _PreferencesExercisePageState extends State<PreferencesExercisePage> {
  final TextEditingController _userNameController = TextEditingController();
  AppThemeChoice _theme = AppThemeChoice.claro;
  LanguageChoice _language = LanguageChoice.portugues;

  @override
  void dispose() {
    _userNameController.dispose();
    super.dispose();
  }

  String _themeLabel(AppThemeChoice theme) {
    switch (theme) {
      case AppThemeChoice.claro:
        return 'Claro';
      case AppThemeChoice.escuro:
        return 'Escuro';
    }
  }

  String _languageLabel(LanguageChoice language) {
    switch (language) {
      case LanguageChoice.portugues:
        return 'Portugues';
      case LanguageChoice.ingles:
        return 'Ingles';
      case LanguageChoice.espanhol:
        return 'Espanhol';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _userNameController,
            decoration: const InputDecoration(
              labelText: 'Nome de usuario',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          const Text('Tema', style: TextStyle(fontWeight: FontWeight.w600)),
          RadioListTile<AppThemeChoice>(
            value: AppThemeChoice.claro,
            groupValue: _theme,
            onChanged: (value) => setState(() => _theme = value!),
            title: const Text('Claro'),
          ),
          RadioListTile<AppThemeChoice>(
            value: AppThemeChoice.escuro,
            groupValue: _theme,
            onChanged: (value) => setState(() => _theme = value!),
            title: const Text('Escuro'),
          ),
          const Text('Idioma', style: TextStyle(fontWeight: FontWeight.w600)),
          RadioListTile<LanguageChoice>(
            value: LanguageChoice.portugues,
            groupValue: _language,
            onChanged: (value) => setState(() => _language = value!),
            title: const Text('Portugues'),
          ),
          RadioListTile<LanguageChoice>(
            value: LanguageChoice.ingles,
            groupValue: _language,
            onChanged: (value) => setState(() => _language = value!),
            title: const Text('Ingles'),
          ),
          RadioListTile<LanguageChoice>(
            value: LanguageChoice.espanhol,
            groupValue: _language,
            onChanged: (value) => setState(() => _language = value!),
            title: const Text('Espanhol'),
          ),
          const SizedBox(height: 16),
          Text(
            'Usuario: ${_userNameController.text.isEmpty ? '-' : _userNameController.text}',
          ),
          Text('Tema: ${_themeLabel(_theme)}'),
          Text('Idioma: ${_languageLabel(_language)}'),
        ],
      ),
    );
  }
}
