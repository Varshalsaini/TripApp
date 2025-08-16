import 'dart:convert';

class JwtUtils {
  // Decode JWT token without verification (for display purposes)
  static Map<String, dynamic>? decodeToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        return null;
      }

      // Decode the payload (second part)
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final resp = utf8.decode(base64Url.decode(normalized));
      final payloadMap = json.decode(resp);

      return payloadMap;
    } catch (e) {
      print('Error decoding JWT token: $e');
      return null;
    }
  }

  // Get user ID from token
  static String? getUserId(String token) {
    final payload = decodeToken(token);
    return payload?['id'];
  }

  // Get token expiration time
  static DateTime? getExpirationTime(String token) {
    final payload = decodeToken(token);
    if (payload?['exp'] != null) {
      return DateTime.fromMillisecondsSinceEpoch(payload!['exp'] * 1000);
    }
    return null;
  }

  // Check if token is expired
  static bool isTokenExpired(String token) {
    final expirationTime = getExpirationTime(token);
    if (expirationTime == null) return true;

    return DateTime.now().isAfter(expirationTime);
  }

  // Get token creation time
  static DateTime? getIssuedAt(String token) {
    final payload = decodeToken(token);
    if (payload?['iat'] != null) {
      return DateTime.fromMillisecondsSinceEpoch(payload!['iat'] * 1000);
    }
    return null;
  }

  // Get token issuer
  static String? getIssuer(String token) {
    final payload = decodeToken(token);
    return payload?['iss'];
  }

  // Get token audience
  static String? getAudience(String token) {
    final payload = decodeToken(token);
    return payload?['aud'];
  }

  // Get all claims from token
  static Map<String, dynamic>? getAllClaims(String token) {
    return decodeToken(token);
  }

  // Format token for display (truncated)
  static String formatTokenForDisplay(String token) {
    if (token.length <= 20) return token;
    return '${token.substring(0, 10)}...${token.substring(token.length - 10)}';
  }
}
