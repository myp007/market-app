import 'package:flutter/material.dart';
import 'package:nexus_market_app/core/constants/app_colors.dart';
import 'package:nexus_market_app/features/market/domain/models/market.dart';

class MarketCard extends StatelessWidget {
  final Market market;
  final VoidCallback? onTap;

  const MarketCard({
    super.key,
    required this.market,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Colors
    final greenColor = const Color(0xFF10B981); // Emerald 500
    final redColor = const Color(0xFFEF4444);   // Red 500

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Event Title)
                if (market.eventTitle != null) ...[
                  Text(
                    market.eventTitle!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                
                // Title and Chart Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        market.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.heading,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (market.isBinary && (market.options?.isNotEmpty ?? false)) ...[
                      const SizedBox(width: 12),
                      _MarketChart(percentage: market.options![0].price ?? 50),
                    ],
                  ],
                ),
                
                const SizedBox(height: 16),

                // Options View
                if (market.isBinary)
                  _buildBinaryOptions(greenColor, redColor)
                else
                  _buildMultipleOptions(),

                const SizedBox(height: 16),

                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${market.volume.toStringAsFixed(2)} 交易量',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                    ),
                     Icon(Icons.bookmark_border, size: 18, color: Colors.grey.shade400),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBinaryOptions(Color green, Color red) {
     final options = market.options ?? [];
     if (options.length < 2) return const SizedBox();

     return Row(
       children: [
         // Option 1 (Green)
         Expanded(
           child: Container(
             padding: const EdgeInsets.symmetric(vertical: 12),
             alignment: Alignment.center,
             decoration: BoxDecoration(
               color: green.withOpacity(0.1),
               borderRadius: BorderRadius.circular(8),
             ),
             child: Text(
               options[0].name,
               style: TextStyle(
                 color: green,
                 fontWeight: FontWeight.bold,
                 fontSize: 14,
               ),
             ),
           ),
         ),
         const SizedBox(width: 12),
         // Option 2 (Red)
          Expanded(
           child: Container(
             padding: const EdgeInsets.symmetric(vertical: 12),
             alignment: Alignment.center,
             decoration: BoxDecoration(
               color: red.withOpacity(0.1),
               borderRadius: BorderRadius.circular(8),
             ),
             child: Text(
               options[1].name,
               style: TextStyle(
                 color: red,
                 fontWeight: FontWeight.bold,
                 fontSize: 14,
               ),
             ),
           ),
         ),
       ],
     );
  }

  Widget _buildMultipleOptions() {
    final options = market.options ?? [];
    // Show top 3
    final displayOptions = options.take(3).toList();
    
    return Column(
      children: displayOptions.map((opt) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
             color: Colors.grey.shade50,
             borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                opt.name,
                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
              ),
              Text(
                '${(opt.price ?? 0).toInt()}%', 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _MarketChart extends StatelessWidget {
  final double percentage;
  const _MarketChart({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 48,
          height: 48,
          child: CircularProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.grey.shade100,
            color: const Color(0xFFEAB308), // Yellow-ish like screenshot
            strokeWidth: 4,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             Text(
              '${percentage.toInt()}%',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
             const Text(
              'chance',
              style: TextStyle(fontSize: 8, color: Colors.grey, height: 1),
            ),
          ],
        ),
      ],
    );
  }
}
