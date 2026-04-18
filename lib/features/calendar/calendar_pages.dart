import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../models/exercise_models.dart';

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

String _dateLabel(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String _timeLabel(TimeOfDay timeOfDay) {
  final hour = timeOfDay.hour.toString().padLeft(2, '0');
  final minute = timeOfDay.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

class EventSchedulerExercisePage extends StatefulWidget {
  const EventSchedulerExercisePage({super.key});

  @override
  State<EventSchedulerExercisePage> createState() =>
      _EventSchedulerExercisePageState();
}

class _EventSchedulerExercisePageState
    extends State<EventSchedulerExercisePage> {
  final TextEditingController _eventTitleController = TextEditingController();
  final TextEditingController _eventTimeController = TextEditingController(
    text: '09:00',
  );
  final List<ScheduledEvent> _events = [];
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  void dispose() {
    _eventTitleController.dispose();
    _eventTimeController.dispose();
    super.dispose();
  }

  List<ScheduledEvent> _eventsForDay(DateTime day) {
    final target = _dateOnly(day);
    return _events
        .where((event) => _dateOnly(event.dateTime) == target)
        .toList();
  }

  void _addEvent() {
    final title = _eventTitleController.text.trim();
    final timeText = _eventTimeController.text.trim();
    if (title.isEmpty) {
      return;
    }

    final timeParts = timeText.split(':');
    final hour = timeParts.isNotEmpty ? int.tryParse(timeParts.first) ?? 9 : 9;
    final minute = timeParts.length > 1 ? int.tryParse(timeParts[1]) ?? 0 : 0;
    final eventDateTime = DateTime(
      _selectedDay.year,
      _selectedDay.month,
      _selectedDay.day,
      hour,
      minute,
    );

    setState(() {
      _events.add(
        ScheduledEvent(
          title: title,
          dateTime: eventDateTime,
          timeText: _timeLabel(TimeOfDay(hour: hour, minute: minute)),
        ),
      );
      _events.sort((left, right) => left.dateTime.compareTo(right.dateTime));
      _eventTitleController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _eventsForDay(_selectedDay);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TableCalendar<ScheduledEvent>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2035, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            eventLoader: _eventsForDay,
            calendarStyle: const CalendarStyle(markersMaxCount: 1),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _eventTitleController,
            decoration: const InputDecoration(
              labelText: 'Nome do evento',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _eventTimeController,
            decoration: const InputDecoration(
              labelText: 'Hora do evento (HH:mm)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _addEvent,
            icon: const Icon(Icons.event_available),
            label: const Text('Adicionar evento'),
          ),
          const SizedBox(height: 12),
          Text(
            'Eventos em ${_dateLabel(_selectedDay)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          if (selectedEvents.isEmpty)
            const Card(child: ListTile(title: Text('Nenhum evento nesta data')))
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: selectedEvents.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final event = selectedEvents[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.schedule),
                    title: Text(event.title),
                    subtitle: Text(
                      '${_dateLabel(event.dateTime)} - ${event.timeText}',
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class PersonalDiaryExercisePage extends StatefulWidget {
  const PersonalDiaryExercisePage({super.key});

  @override
  State<PersonalDiaryExercisePage> createState() =>
      _PersonalDiaryExercisePageState();
}

class _PersonalDiaryExercisePageState extends State<PersonalDiaryExercisePage> {
  final TextEditingController _entryController = TextEditingController();
  final Map<DateTime, String> _entries = {};
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    _entryController.text = '';
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  List<DiaryEntry> _entriesForDay(DateTime day) {
    final content = _entries[_dateOnly(day)];
    if (content == null) {
      return const [];
    }
    return [DiaryEntry(date: _dateOnly(day), content: content)];
  }

  void _saveEntry() {
    final text = _entryController.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _entries[_dateOnly(_selectedDay)] = text;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Entrada salva com sucesso')));
  }

  @override
  Widget build(BuildContext context) {
    final currentEntry = _entries[_dateOnly(_selectedDay)] ?? '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TableCalendar<DiaryEntry>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2035, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
                _entryController.text = _entries[_dateOnly(selectedDay)] ?? '';
              });
            },
            eventLoader: _entriesForDay,
          ),
          const SizedBox(height: 16),
          Text(
            'Entrada para ${_dateLabel(_selectedDay)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _entryController,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'Escreva sua entrada',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _saveEntry,
            icon: const Icon(Icons.bookmark_add),
            label: const Text('Salvar entrada'),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_note),
              title: Text(
                currentEntry.isEmpty
                    ? 'Nenhuma entrada salva'
                    : 'Entrada existente',
              ),
              subtitle: Text(
                currentEntry.isEmpty
                    ? 'Selecione um dia com marcador ou crie uma nova entrada.'
                    : currentEntry,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
