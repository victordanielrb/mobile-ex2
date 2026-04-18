import 'package:flutter/material.dart';

import '../../models/exercise_models.dart';

class CitiesSearchExercisePage extends StatefulWidget {
  const CitiesSearchExercisePage({super.key});

  @override
  State<CitiesSearchExercisePage> createState() =>
      _CitiesSearchExercisePageState();
}

class _CitiesSearchExercisePageState extends State<CitiesSearchExercisePage> {
  final List<String> _cities = const [
    'Sao Paulo',
    'Rio de Janeiro',
    'Belo Horizonte',
    'Brasilia',
    'Curitiba',
    'Porto Alegre',
    'Salvador',
    'Fortaleza',
    'Recife',
    'Goiania',
  ];
  String? _selectedCity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Autocomplete<String>(
            optionsBuilder: (textEditingValue) {
              if (textEditingValue.text.isEmpty) {
                return const Iterable<String>.empty();
              }

              return _cities.where(
                (city) => city.toLowerCase().contains(
                  textEditingValue.text.toLowerCase(),
                ),
              );
            },
            onSelected: (value) => setState(() => _selectedCity = value),
            fieldViewBuilder:
                (context, controller, focusNode, onFieldSubmitted) {
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: const InputDecoration(
                      labelText: 'Pesquisar cidade',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => onFieldSubmitted(),
                  );
                },
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_city_outlined),
              title: const Text('Cidade selecionada'),
              subtitle: Text(_selectedCity ?? 'Nenhuma cidade selecionada'),
            ),
          ),
        ],
      ),
    );
  }
}

class CountriesCapitalExercisePage extends StatefulWidget {
  const CountriesCapitalExercisePage({super.key});

  @override
  State<CountriesCapitalExercisePage> createState() =>
      _CountriesCapitalExercisePageState();
}

class _CountriesCapitalExercisePageState
    extends State<CountriesCapitalExercisePage> {
  final List<CountryCapital> _countries = const [
    CountryCapital(country: 'Brasil', capital: 'Brasilia'),
    CountryCapital(country: 'Argentina', capital: 'Buenos Aires'),
    CountryCapital(country: 'Chile', capital: 'Santiago'),
    CountryCapital(country: 'Uruguai', capital: 'Montevideo'),
    CountryCapital(country: 'Peru', capital: 'Lima'),
    CountryCapital(country: 'Colombia', capital: 'Bogota'),
  ];

  CountryCapital? _selectedCountry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Autocomplete<CountryCapital>(
            displayStringForOption: (option) => option.country,
            optionsBuilder: (textEditingValue) {
              if (textEditingValue.text.isEmpty) {
                return const Iterable<CountryCapital>.empty();
              }

              return _countries.where(
                (country) => country.country.toLowerCase().contains(
                  textEditingValue.text.toLowerCase(),
                ),
              );
            },
            onSelected: (value) {
              setState(() {
                _selectedCountry = value;
              });
            },
            fieldViewBuilder:
                (context, controller, focusNode, onFieldSubmitted) {
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: const InputDecoration(
                      labelText: 'Pesquisar pais',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => onFieldSubmitted(),
                  );
                },
          ),
          const SizedBox(height: 16),
          const SizedBox(height: 16),
          Text('Pais selecionado: ${_selectedCountry?.country ?? '-'}'),
          Text('Capital: ${_selectedCountry?.capital ?? '-'}'),
        ],
      ),
    );
  }
}
