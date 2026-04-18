import 'package:flutter/material.dart';

import '../features/autocomplete/autocomplete_pages.dart';
import '../features/calendar/calendar_pages.dart';
import '../features/list_components/list_components_pages.dart';
import '../features/radio_textfield/radio_textfield_pages.dart';
import '../features/tabview/product_catalog_page.dart';

class ExerciciosHomePage extends StatelessWidget {
  const ExerciciosHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 10,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exercicios Flutter'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: '1. Compras'),
              Tab(text: '2. Tarefas'),
              Tab(text: '3. Notas'),
              Tab(text: '4. Feedback'),
              Tab(text: '5. Preferencias'),
              Tab(text: '6. Cidades'),
              Tab(text: '7. Paises'),
              Tab(text: '8. Eventos'),
              Tab(text: '9. Diario'),
              Tab(text: '10. Catalogo'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ShoppingListExercisePage(),
            DailyTasksExercisePage(),
            QuickNotesExercisePage(),
            FeedbackFormExercisePage(),
            PreferencesExercisePage(),
            CitiesSearchExercisePage(),
            CountriesCapitalExercisePage(),
            EventSchedulerExercisePage(),
            PersonalDiaryExercisePage(),
            ProductCatalogExercisePage(),
          ],
        ),
      ),
    );
  }
}
