import 'dart:convert';

List<Place> placeFromJson(String str) =>
    List<Place>.from(json.decode(str).map((x) => Place.fromJson(x)));

class Place {
  final int id;
  final String name;
  final String state;
  final String category;
  final String description;
  final String imageUrl; // Note: We rename 'image_url' to 'imageUrl'
  final double latitude;
  final double longitude;
  final String contact;
  final double rating;

  Place({
    required this.id,
    required this.name,
    required this.state,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.contact,
    required this.rating,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as int,
      name: json['name'],
      state: json['state'],
      category: json['category'],
      description: json['description'],
      // We read from 'image_url' and save it to our 'imageUrl' variable
      imageUrl: json['image_url'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      contact: json['contact'],
      rating: (json['rating'] as num).toDouble(),
    );
  }
}
