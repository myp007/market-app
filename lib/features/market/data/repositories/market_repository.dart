import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexus_market_app/core/constants/api_endpoints.dart';
import 'package:nexus_market_app/core/network/api_client.dart';
import 'package:nexus_market_app/features/market/domain/models/market.dart';
import 'package:nexus_market_app/features/market/domain/models/category.dart';
import 'package:nexus_market_app/features/market/domain/models/event.dart';

final marketRepositoryProvider = Provider<MarketRepository>((ref) {
  return MarketRepository(ref.watch(apiClientProvider));
});

class MarketRepository {
  final Dio dio;

  MarketRepository(this.dio);

  Future<List<Market>> getMarkets() async {
    try {
      final response = await dio.get(ApiEndpoints.markets);
      final data = response.data;
      if (data['success'] == true) {
        final List<dynamic> marketsJson = data['data'];
        return marketsJson.map((json) => Market.fromJson(json)).toList();
      } else {
        throw Exception(data['message'] ?? 'Failed to fetch markets');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<List<Market>> getOpenMarkets() async {
    try {
      final response = await dio.get(ApiEndpoints.openMarkets);
      final data = response.data;
      if (data['success'] == true) {
         final List<dynamic> marketsJson = data['data'];
        return marketsJson.map((json) => Market.fromJson(json)).toList();
      } else {
         throw Exception(data['message'] ?? 'Failed to fetch open markets');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<List<Category>> getMainCategories() async {
    try {
      final response = await dio.get(ApiEndpoints.categories); 
      final data = response.data;
      if (data['success'] == true) {
        final List<dynamic> jsonList = data['data'];
        return jsonList.map((json) => Category.fromJson(json)).toList();
      } else {
        return _dummyCategories; 
      }
    } catch (e) {
      return _dummyCategories;
    }
  }

  Future<dynamic> getCategoryHierarchy() async {
    try {
      final response = await dio.get(ApiEndpoints.hierarchy);
      return response.data['data'];
    } catch (e) {
      return [];
    }
  }

  Future<List<Event>> getEventsByCategory(String categoryId) async {
    try {
      // Endpoint: /api/events?mainCategoryId={categoryId}
      // If categoryId is 'home' or similar, we might fetch defaults or all.
      // H5 uses mainCategoryId=40 for filter.
      final response = await dio.get(
        ApiEndpoints.events, 
        queryParameters: {
          if (categoryId != 'home') 'mainCategoryId': categoryId,
        },
      ); 
       final data = response.data;
      if (data['success'] == true) {
        final List<dynamic> jsonList = data['data'];
        return jsonList.map((json) => Event.fromJson(json)).toList();
      } else {
        return _dummyEvents(categoryId);
      }
    } catch (e) {
       return _dummyEvents(categoryId);
    }
  }

  // Dummy Data Generators
  final List<Category> _dummyCategories = [
    Category(id: 'home', name: 'home', label: '首页', icon: '🏠', serverId: 'home'),
    Category(id: 'lol', name: 'league_of_legends', label: '英雄联盟', icon: 'L', serverId: 'lol'),
    Category(id: 'hok', name: 'honor_of_kings', label: '王者荣耀', icon: 'K', serverId: 'hok'),
    Category(id: 'cf', name: 'cross_fire', label: '穿越火线', icon: 'C', serverId: 'cf'),
  ];

  List<Event> _dummyEvents(String categoryId) {
    if (categoryId == 'hok') {
      return [
        Event(
          eventId: 'evt_1',
          title: '20260118湖人 VS 勇士',
          subTitle: '今日比赛',
          startTime: DateTime.now().add(const Duration(hours: 4)),
          status: 'live',
          categoryId: 'hok',
          totalVolume: 92.00,
          marketCount: 5,
        ),
        Event(
          eventId: 'evt_2',
          title: 'BLG VS QG',
          subTitle: '冬季赛',
          startTime: DateTime.now().add(const Duration(days: 1)),
          status: 'upcoming',
          categoryId: 'hok',
          totalVolume: 0,
          marketCount: 1,
        ),
         Event(
          eventId: 'evt_3',
          title: 'KGL 春季赛',
          startTime: DateTime.now().add(const Duration(days: 2)),
          status: 'upcoming',
          categoryId: 'hok',
          totalVolume: 482.00,
          marketCount: 1,
        ),
      ];
    }
    return [];
  }
}
