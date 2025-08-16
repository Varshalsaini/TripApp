import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/jwt_utils.dart';
import '../services/api_service.dart';

class TokenInfoScreen extends StatefulWidget {
  const TokenInfoScreen({super.key});

  @override
  State<TokenInfoScreen> createState() => _TokenInfoScreenState();
}

class _TokenInfoScreenState extends State<TokenInfoScreen> {
  String? _currentToken;
  Map<String, dynamic>? _tokenClaims;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTokenInfo();
  }

  Future<void> _loadTokenInfo() async {
    try {
      final token = await ApiService.getToken();
      setState(() {
        _currentToken = token;
        _tokenClaims = token != null ? JwtUtils.getAllClaims(token) : null;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JWT Token Info'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTokenStatusCard(),
                    const SizedBox(height: 16),
                    if (_currentToken != null) ...[
                      _buildTokenDetailsCard(),
                      const SizedBox(height: 16),
                      _buildTokenClaimsCard(),
                      const SizedBox(height: 16),
                      _buildTokenActionsCard(),
                    ] else
                      _buildNoTokenCard(),
                  ],
                ),
              ),
    );
  }

  Widget _buildTokenStatusCard() {
    final hasToken = _currentToken != null;
    final isExpired = hasToken && JwtUtils.isTokenExpired(_currentToken!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  hasToken ? Icons.check_circle : Icons.cancel,
                  color: hasToken ? Colors.green : Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Token Status',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              hasToken
                  ? isExpired
                      ? 'Token is expired'
                      : 'Token is valid'
                  : 'No token found',
              style: TextStyle(
                color:
                    hasToken
                        ? isExpired
                            ? Colors.red
                            : Colors.green
                        : Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTokenDetailsCard() {
    if (_currentToken == null) return const SizedBox.shrink();

    final userId = JwtUtils.getUserId(_currentToken!);
    final issuedAt = JwtUtils.getIssuedAt(_currentToken!);
    final expiresAt = JwtUtils.getExpirationTime(_currentToken!);
    final formattedToken = JwtUtils.formatTokenForDisplay(_currentToken!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Token Details',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildDetailRow('User ID', userId ?? 'N/A'),
            _buildDetailRow('Issued At', issuedAt?.toString() ?? 'N/A'),
            _buildDetailRow('Expires At', expiresAt?.toString() ?? 'N/A'),
            _buildDetailRow('Token (truncated)', formattedToken),
          ],
        ),
      ),
    );
  }

  Widget _buildTokenClaimsCard() {
    if (_tokenClaims == null) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Token Claims', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...(_tokenClaims!.entries.map(
              (entry) => _buildDetailRow(entry.key, entry.value.toString()),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTokenActionsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Actions', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _refreshToken(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh Token'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _logout(),
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoTokenCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.info_outline, size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No JWT Token Found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Please login to see your JWT token information.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontFamily: 'monospace')),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshToken() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    await authService.initialize();
    await _loadTokenInfo();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Token refreshed'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _logout() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    await authService.logout();

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Logged out successfully'),
          backgroundColor: Colors.blue,
        ),
      );
    }
  }
}
