class Activity {
  final String? id;
  final double latitude;
  final double longitude;
  final String imageUrl;
  final String timestamp;

  Activity({
    this.id,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
    required this.timestamp,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['_id']?.toString(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      imageUrl: json['image_url'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'image_url': imageUrl,
    'timestamp': timestamp,
  };
}