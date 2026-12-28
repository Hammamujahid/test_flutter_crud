import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test_flutter_crud/models/asset_model.dart';

class AssetService {
  static const String baseUrl =
      'https://6b2b6708087af5a3abca0c4f.mockapi.io/api/assets';

  static Future<List<Asset>?> fetchAssets() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse.map((post) => Asset.fromJson(post)).toList();
      } else {
        throw Exception('Failed to get data');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<Asset?> fetchAsset(String id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));

      if (response.statusCode == 200) {
        return Asset.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to get data by id');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<Asset?> createAsset(Asset asset) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(Asset.fromJson),
      );

      if (response.statusCode == 200) {
        return Asset.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to create data');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<Asset?> editAsset(String id, Asset asset) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/$id'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(Asset.fromJson),
      );

      if (response.statusCode == 200) {
        return Asset.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to edit data');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<bool> deleteAsset(String id) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/$id'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(Asset.fromJson),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Failed to delete data');
      }
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }
}
