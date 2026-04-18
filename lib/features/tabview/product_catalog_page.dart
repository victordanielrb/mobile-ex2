import 'package:flutter/material.dart';

import '../../models/exercise_models.dart';

class ProductCatalogExercisePage extends StatelessWidget {
  const ProductCatalogExercisePage({super.key});

  List<CatalogProduct> _buildProducts(String category, List<String> names) {
    return names
        .map((name) => CatalogProduct(name: name, category: category))
        .toList();
  }

  Widget _buildCategoryList(List<CatalogProduct> products) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(product.name),
            subtitle: Text(product.category),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final electronics = _buildProducts('Eletronicos', [
      'Smartphone',
      'Notebook',
      'Fone Bluetooth',
      'Tablet',
    ]);
    final clothes = _buildProducts('Roupas', [
      'Camiseta',
      'Jaqueta',
      'Calca Jeans',
      'Tenis',
    ]);
    final books = _buildProducts('Livros', [
      'Clean Code',
      'Flutter na Pratica',
      'Algoritmos e Estruturas de Dados',
      'Design Patterns',
    ]);

    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const Material(
            color: Colors.transparent,
            child: TabBar(
              tabs: [
                Tab(text: 'Eletronicos'),
                Tab(text: 'Roupas'),
                Tab(text: 'Livros'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildCategoryList(electronics),
                _buildCategoryList(clothes),
                _buildCategoryList(books),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
