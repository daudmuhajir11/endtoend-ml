import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Default URL is configured for Web/Desktop/iOS.
  // Android emulator will need http://10.0.2.2:5000
  String baseUrl;

  ApiService({this.baseUrl = 'http://127.0.0.1:5000'});

  /// Predict California House Price based on 8 features.
  /// Features: MedInc, HouseAge, AveRooms, AveBedrms, Population, AveOccup, Latitude, Longitude
  Future<Map<String, dynamic>> predictHousePrice(Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/api/predict/');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        if (body['success'] == true) {
          return {
            'success': true,
            'prediction': body['data'], // Predicted price (string value like "2.450")
          };
        } else {
          return {
            'success': false,
            'message': body['error'] ?? 'Prediction failed',
          };
        }
      } else {
        final errorMsg = _tryParseError(response.body);
        return {
          'success': false,
          'message': errorMsg ?? 'Server error (${response.statusCode})',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Failed to connect to server: $e',
      };
    }
  }

  /// Categorize customer segment (clustering) based on 3 features.
  /// Features: Age, AnnualIncome, SpendingScore
  Future<Map<String, dynamic>> clusterCustomer(Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/api/cluster/');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        if (body['success'] == true) {
          return {
            'success': true,
            'cluster': body['data'], // Cluster integer (0, 1, 2, 3)
          };
        } else {
          return {
            'success': false,
            'message': body['error'] ?? 'Clustering failed',
          };
        }
      } else {
        final errorMsg = _tryParseError(response.body);
        return {
          'success': false,
          'message': errorMsg ?? 'Server error (${response.statusCode})',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Failed to connect to server: $e',
      };
    }
  }

  String? _tryParseError(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded['error'] ?? decoded['message'];
    } catch (_) {
      return null;
    }
  }
}
