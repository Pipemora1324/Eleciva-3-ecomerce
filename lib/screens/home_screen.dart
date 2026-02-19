import 'package:flutter/material.dart';
import '../data/cart_manager.dart';
import '../data/products_data.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_badge.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CartManager _cartManager = CartManager();
  String _selectedCategory = 'Todos';

  List<String> get _categories {
    final cats = sampleProducts.map((p) => p.category).toSet().toList()
      ..sort();
    return ['Todos', ...cats];
  }

  List get _filteredProducts => _selectedCategory == 'Todos'
      ? sampleProducts
      : sampleProducts
          .where((p) => p.category == _selectedCategory)
          .toList();

  void _refreshCart() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.computer, size: 22),
            SizedBox(width: 8),
            Text('Tienda Tecnológica'),
          ],
        ),
        actions: [
          CartBadge(
            itemCount: _cartManager.totalItemCount,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(onCartChanged: _refreshCart),
                ),
              );
              _refreshCart();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeaderBanner(),
          _buildCategoryFilter(),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                Text(
                  '${_filteredProducts.length} producto${_filteredProducts.length != 1 ? 's' : ''} encontrado${_filteredProducts.length != 1 ? 's' : ''}',
                  style: const TextStyle(
                      color: Colors.white54, fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filteredProducts.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts[index];
                      return ProductCard(
                        product: product,
                        onViewDetails: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailScreen(
                                product: product,
                                onCartChanged: _refreshCart,
                              ),
                            ),
                          );
                          _refreshCart();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.accentColor, AppTheme.surfaceColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bienvenido a TechStore',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Los mejores productos tecnológicos al mejor precio',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 54,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) =>
                  setState(() => _selectedCategory = category),
              backgroundColor: AppTheme.cardColor,
              selectedColor:
                  AppTheme.priceColor.withValues(alpha: 0.25),
              checkmarkColor: AppTheme.priceColor,
              labelStyle: TextStyle(
                color: isSelected
                    ? AppTheme.priceColor
                    : Colors.white60,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: 13,
              ),
              side: BorderSide(
                color: isSelected
                    ? AppTheme.priceColor
                    : Colors.white24,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined,
              color: Colors.white30, size: 64),
          SizedBox(height: 16),
          Text(
            'No hay productos en esta categoría',
            style: TextStyle(color: Colors.white38, fontSize: 16),
          ),
        ],
      ),
    );
  }
}