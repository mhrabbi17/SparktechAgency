import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class OrderService {
  static const String baseUrl = 'http://10.10.7.111:5000/api/v1';

  // Create Order
  static Future<ApiResponse> createOrder({
    required Map<String, dynamic> pickupLocation,
    required Map<String, dynamic> destinationLocation,
    required String receiversName,
    required String contact,
    required String additionalInformation,
    required String parcelType,
    required double parcelValue,
    required double minParcelWeight,
    required double maxParcelWeight,
    required String ride,
  }) async {
    try {
      final token = await _getToken();
      if (token == null) {
        return ApiResponse.error('Not authenticated');
      }

      final url = Uri.parse('$baseUrl/order');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'pickupLocation': pickupLocation,
          'destinationLocation': destinationLocation,
          'receiversName': receiversName,
          'contact': contact,
          'additionalInformation': additionalInformation,
          'parcelType': parcelType,
          'parcelValue': parcelValue,
          'minParcelWeight': minParcelWeight,
          'maxParcelWeight': maxParcelWeight,
          'ride': ride,
        }),
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        return ApiResponse.success(responseData);
      } else {
        return ApiResponse.error(
          responseData['message'] ?? 'Failed to create order',
          response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // Get User Order History
  static Future<ApiResponse> getUserOrderHistory({
    String? status,
    String? searchTerm,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final token = await _getToken();
      if (token == null) {
        return ApiResponse.error('Not authenticated');
      }

      // Build query parameters
      final queryParams = <String, String>{
        'page': page.toString(),
        'limit': limit.toString(),
      };

      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status;
      }

      if (searchTerm != null && searchTerm.isNotEmpty) {
        queryParams['searchTerm'] = searchTerm;
      }

      final uri = Uri.parse('$baseUrl/report/user-order-history')
          .replace(queryParameters: queryParams);

      final response = await http.get(
        uri,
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
          responseData['message'] ?? 'Failed to get order history',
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

// Order Data Models
class OrderLocation {
  final String type;
  final String address;
  final List<double> coordinates;

  OrderLocation({
    required this.type,
    required this.address,
    required this.coordinates,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'address': address,
      'coordinates': coordinates,
    };
  }

  factory OrderLocation.fromJson(Map<String, dynamic> json) {
    return OrderLocation(
      type: json['type'],
      address: json['address'],
      coordinates: List<double>.from(json['coordinates']),
    );
  }
}

class Order {
  final String id;
  final String orderId;
  final OrderLocation pickupLocation;
  final OrderLocation destinationLocation;
  final String receiversName;
  final String contact;
  final String? additionalInformation;
  final String parcelType;
  final double parcelValue;
  final double? parcelWeight;
  final String ride;
  final double distance;
  final double deliveryCharge;
  final double commissionAmount;
  final double riderAmount;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.orderId,
    required this.pickupLocation,
    required this.destinationLocation,
    required this.receiversName,
    required this.contact,
    this.additionalInformation,
    required this.parcelType,
    required this.parcelValue,
    this.parcelWeight,
    required this.ride,
    required this.distance,
    required this.deliveryCharge,
    required this.commissionAmount,
    required this.riderAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'],
      orderId: json['orderId'],
      pickupLocation: OrderLocation.fromJson(json['pickupLocation']),
      destinationLocation: OrderLocation.fromJson(json['destinationLocation']),
      receiversName: json['receiversName'],
      contact: json['contact'],
      additionalInformation: json['additionalInformation'],
      parcelType: json['parcelType'],
      parcelValue: json['parcelValue'].toDouble(),
      parcelWeight: json['parcelWeight']?.toDouble(),
      ride: json['ride'],
      distance: json['distance'].toDouble(),
      deliveryCharge: json['deliveryCharge'].toDouble(),
      commissionAmount: json['commissionAmount'].toDouble(),
      riderAmount: json['riderAmount'].toDouble(),
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}