import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/device_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.restful-api.dev/objects';
  
  // Get all devices
  static Future<List<DeviceModel>> getAllDevices() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => DeviceModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load devices: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching devices: $e');
    }
  }
  
  // Get devices by IDs
  static Future<List<DeviceModel>> getDevicesByIds(List<String> ids) async {
    try {
      final idsQuery = ids.map((id) => 'id=$id').join('&');
      final response = await http.get(Uri.parse('$baseUrl?$idsQuery'));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => DeviceModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load devices by IDs: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching devices by IDs: $e');
    }
  }
  
  // Get single device
  static Future<DeviceModel> getDevice(String id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(response.body);
        return DeviceModel.fromJson(json);
      } else {
        throw Exception('Failed to load device: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching device: $e');
    }
  }
  
  // Create new device
  static Future<DeviceModel> createDevice(DeviceModel device) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(device.toJson()),
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return DeviceModel.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to create device: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating device: $e');
    }
  }
  
  // Update device
  static Future<DeviceModel> updateDevice(String id, DeviceModel device) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(device.toJson()),
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return DeviceModel.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to update device: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating device: $e');
    }
  }
  
  // Delete device
  static Future<String> deleteDevice(String id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse['message'] ?? 'Device deleted successfully';
      } else {
        throw Exception('Failed to delete device: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting device: $e');
    }
  }
}
