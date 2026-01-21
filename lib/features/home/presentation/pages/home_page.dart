import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_market_app/core/constants/app_colors.dart';
import 'package:nexus_market_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:nexus_market_app/features/market/presentation/providers/market_provider.dart';
import 'package:nexus_market_app/core/network/solana_service.dart';
import 'package:nexus_market_app/shared/widgets/event_card.dart';
import 'package:nexus_market_app/shared/widgets/market_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    
    // Verify Solana Connection (Async)
    WidgetsBinding.instance.addPostFrameCallback((_) async {
       try {
         final solanaService = ref.read(solanaServiceProvider);
         final accountInfo = await solanaService.getAccountInfo(SolanaService.programId); // Check Program Account
         debugPrint('✅ Connected to Solana Devnet. Program Account Found: ${accountInfo != null}');
       } catch (e) {
         debugPrint('❌ Failed to connect to Solana: $e');
       }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final user = authState.value;
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // Logo
             Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: const Row(
                children: [
                   Icon(Icons.flash_on, color: AppColors.primary), // Placeholder logo
                   SizedBox(width: 4),
                   Text('Horse', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.heading)),
                ]
              )
            ),
          ],
        ),
        actions: [
          // Wallet / User Info
          if (user != null) ...[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Text('💰', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 4),
                  Text(
                    '\$${user.usdcAccount ?? "0.00"}', // Replace with real balance
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 20, color: Colors.white),
              ),
            ),
          ] else
            TextButton(
              onPressed: () => context.push('/login'),
              child: const Text('Login'),
            ),
        ],
        // Category Tabs
        bottom: categoriesAsync.when(
          data: (categories) {
            // Ensure TabController is in sync with categories length
            if (_tabController.length != categories.length) {
              _tabController.dispose();
              _tabController = TabController(length: categories.length, vsync: this);
            }
            
            return TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: AppColors.primary,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primary,
              tabAlignment: TabAlignment.start,
              onTap: (index) {
                ref.read(selectedCategoryProvider.notifier).state = categories[index].serverId ?? categories[index].id;
              },
              tabs: categories.map((cat) => Tab(
                child: Row(
                  children: [
                    if (cat.icon != null) ...[
                      Text(cat.icon!), // Emoji icon
                      const SizedBox(width: 4),
                    ],
                    Text(cat.label),
                  ],
                ),
              )).toList(),
            );
          },
          loading: () => const PreferredSize(
            preferredSize: Size.fromHeight(48),
            child: SizedBox(), // Hide or show loading
          ),
          error: (_, __) => const PreferredSize(
            preferredSize: Size.fromHeight(48),
            child: SizedBox(),
          ),
        ),
      ),
      body: categoriesAsync.when(
        data: (categories) => TabBarView(
          controller: _tabController,
          children: categories.map((cat) => _CategoryView(categoryId: cat.serverId ?? cat.id)).toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error loading categories: $e')),
      ),
    );
  }
}

class _CategoryView extends ConsumerWidget {
  final String categoryId;
  const _CategoryView({required this.categoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (categoryId == 'home') {
       final marketsAsync = ref.watch(openMarketsProvider);
       return marketsAsync.when(
         data: (markets) {
           if (markets.isEmpty) return const Center(child: Text('No open markets'));
           return ListView.builder(
             padding: const EdgeInsets.all(16),
             itemCount: markets.length,
             itemBuilder: (context, index) => MarketCard(market: markets[index]),
           );
         },
         loading: () => const Center(child: CircularProgressIndicator()),
         error: (e, s) => Center(child: Text('Error: $e')),
       );
    }

    final eventsAsync = ref.watch(eventsByCategoryProvider(categoryId));

    return Column(
      children: [
        // Sub-Categories / Filters
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.white,
          child: Row(
            children: [
              _buildFilterPill('全部', true),
              const SizedBox(width: 8),
              _buildFilterPill('职业联赛', false),
            ],
          ),
        ),
        const Divider(height: 1),
        
        // Main Content
        Expanded(
          child: eventsAsync.when(
            data: (events) {
              if (events.isEmpty) {
                 return const Center(child: Text('No events found'));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: events.length,
                itemBuilder: (context, index) {
                   return EventCard(event: events[index]);
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, s) => Center(child: Text('Error: $e')),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterPill(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFEFF6FF) : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? AppColors.primary : Colors.grey.shade700,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }
}
