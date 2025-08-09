import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class DeliveryService {
  static const String baseUrl = 'http://10.10.7.111:5000/api/v1';

  // Assign Delivery
  static Future<ApiResponse> assignDelivery({
    required String deliveryId,
  }) async {
    try {
      final token = await _getToken();
      if (token == null) {
        return ApiResponse.error('Not authenticated');
      }

      final url = Uri.parse('$baseUrl/delivery/$deliveryId/assign');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({}), // Empty body as per API
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        return ApiResponse.success(responseData);
      } else {
        return ApiResponse.error(
          responseData['message'] ?? 'Failed to assign delivery',
          response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // Cancel Delivery Request by User
  static Future<ApiResponse> cancelDeliveryRequest({
    required String deliveryId,
  }) async {
    try {
      final token = await _getToken();
      if (token == null) {
        return ApiResponse.error('Not authenticated');
      }

      final url = Uri.parse('$baseUrl/delivery/$deliveryId/cancel');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        return ApiResponse.success(responseData);
      } else {
        return ApiResponse.error(
          responseData['message'] ?? 'Failed to cancel delivery',
          response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // Token management helper
  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }
}