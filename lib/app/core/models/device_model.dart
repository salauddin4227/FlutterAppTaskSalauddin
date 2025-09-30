class DeviceModel {
  final String id;
  final String name;
  final Map<String, dynamic>? data;
  final String? createdAt;
  final String? updatedAt;

  DeviceModel({
    required this.id,
    required this.name,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    return DeviceModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      data: json['data'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'name': name,
    };
    
    if (data != null) {
      json['data'] = data;
    }
    
    return json;
  }

  // Helper methods to get specific data fields
  String get displayPrice {
    if (data != null && data!['price'] != null) {
      return '\$${data!['price']}';
    }
    return 'Price not available';
  }

  String get displayColor {
    if (data != null) {
      if (data!['color'] != null) return data!['color'];
      if (data!['Color'] != null) return data!['Color'];
      if (data!['Strap Colour'] != null) return data!['Strap Colour'];
    }
    return 'Color not specified';
  }

  String get displayCapacity {
    if (data != null) {
      if (data!['capacity'] != null) return data!['capacity'];
      if (data!['Capacity'] != null) return data!['Capacity'];
      if (data!['capacity GB'] != null) return '${data!['capacity GB']} GB';
    }
    return 'Capacity not specified';
  }

  String get displayDescription {
    if (data != null && data!['Description'] != null) {
      return data!['Description'];
    }
    return 'No description available';
  }

  // Get a formatted subtitle for the device
  String get subtitle {
    List<String> details = [];
    
    if (data != null) {
      if (data!['color'] != null) details.add(data!['color']);
      if (data!['Color'] != null) details.add(data!['Color']);
      if (data!['capacity'] != null) details.add(data!['capacity']);
      if (data!['Capacity'] != null) details.add(data!['Capacity']);
      if (data!['price'] != null) details.add('\$${data!['price']}');
    }
    
    return details.isNotEmpty ? details.join(' • ') : 'No details available';
  }

  DeviceModel copyWith({
    String? id,
    String? name,
    Map<String, dynamic>? data,
    String? createdAt,
    String? updatedAt,
  }) {
    return DeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
