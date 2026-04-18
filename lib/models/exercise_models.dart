class ShoppingItem {
  const ShoppingItem({required this.name, this.bought = false});

  final String name;
  final bool bought;

  ShoppingItem copyWith({String? name, bool? bought}) {
    return ShoppingItem(name: name ?? this.name, bought: bought ?? this.bought);
  }
}

enum TaskPriority { baixa, media, alta }

class DailyTask {
  const DailyTask({
    required this.title,
    required this.description,
    required this.done,
    required this.priority,
  });

  final String title;
  final String description;
  final bool done;
  final TaskPriority priority;
}

class NoteItem {
  const NoteItem({required this.title, required this.content});

  final String title;
  final String content;
}

enum FeedbackRating { excelente, bom, regular, ruim }

enum AppThemeChoice { claro, escuro }

enum LanguageChoice { portugues, ingles, espanhol }

class CountryCapital {
  const CountryCapital({required this.country, required this.capital});

  final String country;
  final String capital;
}

class ScheduledEvent {
  const ScheduledEvent({
    required this.title,
    required this.dateTime,
    required this.timeText,
  });

  final String title;
  final DateTime dateTime;
  final String timeText;
}

class DiaryEntry {
  const DiaryEntry({required this.date, required this.content});

  final DateTime date;
  final String content;
}

class CatalogProduct {
  const CatalogProduct({required this.name, required this.category});

  final String name;
  final String category;
}
