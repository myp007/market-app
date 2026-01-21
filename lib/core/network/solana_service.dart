import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solana/dto.dart';
import 'package:solana/solana.dart';

final solanaServiceProvider = Provider<SolanaService>((ref) {
  return SolanaService(
    rpcUrl: 'https://api.devnet.solana.com',
    websocketUrl: 'wss://api.devnet.solana.com',
  );
});

class SolanaService {
  late final SolanaClient client;
  final String rpcUrl;
  final String websocketUrl;

  // The Nexus Market Program ID from H5 config (if needed for calls)
  static const String programId = 'GbVeWyDqVRZGRabQX6472FzDvAkHgj7hoimZ3SicYEsF';

  SolanaService({required this.rpcUrl, required this.websocketUrl}) {
    client = SolanaClient(
      rpcUrl: Uri.parse(rpcUrl),
      websocketUrl: Uri.parse(websocketUrl),
    );
  }

  /// Get SOL balance for an address
  Future<double> getBalance(String address) async {
    try {
      final balance = await client.rpcClient.getBalance(
        address,
        commitment: Commitment.confirmed,
      );
      // Convert lamports to SOL
      return balance.value / 1000000000.0;
    } catch (e) {
      throw Exception('Failed to fetch Solana balance: $e');
    }
  }

  /// Get Account Info (verify valid address)
  Future<Account?> getAccountInfo(String address) async {
     try {
       final info = await client.rpcClient.getAccountInfo(
         address,
         commitment: Commitment.confirmed,
       );
       return info?.value;
     } catch (e) {
       return null;
     }
  }
}
