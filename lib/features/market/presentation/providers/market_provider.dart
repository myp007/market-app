import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_market_app/features/market/data/repositories/market_repository.dart';
import 'package:nexus_market_app/features/market/domain/models/category.dart';
import 'package:nexus_market_app/features/market/domain/models/event.dart';
import 'package:nexus_market_app/features/market/domain/models/market.dart';

// Providers
final marketsProvider = FutureProvider<List<Market>>((ref) async {
  final repository = ref.watch(marketRepositoryProvider);
  return repository.getMarkets();
});

final openMarketsProvider = FutureProvider<List<Market>>((ref) async {
  final repository = ref.watch(marketRepositoryProvider);
  return repository.getOpenMarkets();
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repository = ref.watch(marketRepositoryProvider);
  return repository.getMainCategories();
});

final eventsByCategoryProvider = FutureProvider.family<List<Event>, String>((ref, categoryId) async {
  final repository = ref.watch(marketRepositoryProvider);
  return repository.getEventsByCategory(categoryId);
});

// State
final selectedCategoryProvider = StateProvider<String>((ref) => 'home'); // Default to home
