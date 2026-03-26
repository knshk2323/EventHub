class EventModel {
  final String id;
  final String title;
  final String titleRu;
  final String titleKz;
  final String description;
  final String descriptionRu;
  final String descriptionKz;
  final String date;
  final String time;
  final String location;
  final String locationRu;
  final String locationKz;
  final String category;
  final String image;
  final int capacity;
  int registered;
  final String organizerId;
  final String organizerName;
  double rating;
  int totalRatings;
  bool isFavorite;

  EventModel({
    required this.id,
    required this.title,
    required this.titleRu,
    required this.titleKz,
    required this.description,
    required this.descriptionRu,
    required this.descriptionKz,
    required this.date,
    required this.time,
    required this.location,
    required this.locationRu,
    required this.locationKz,
    required this.category,
    required this.image,
    required this.capacity,
    required this.registered,
    required this.organizerId,
    required this.organizerName,
    required this.rating,
    required this.totalRatings,
    this.isFavorite = false,
  });

  String getTitle(String lang) => lang == 'ru' ? titleRu : lang == 'kz' ? titleKz : title;
  String getLocation(String lang) => lang == 'ru' ? locationRu : lang == 'kz' ? locationKz : location;
  String getDescription(String lang) => lang == 'ru' ? descriptionRu : lang == 'kz' ? descriptionKz : description;

  int get spotsLeft => capacity - registered;
  double get fillPercent => registered / capacity;

  EventModel copyWith({
    String? title, String? titleRu, String? titleKz,
    String? description, String? descriptionRu, String? descriptionKz,
    String? date, String? time,
    String? location, String? locationRu, String? locationKz,
    String? category, int? capacity, bool? isFavorite,
  }) => EventModel(
    id: id,
    title: title ?? this.title,
    titleRu: titleRu ?? this.titleRu,
    titleKz: titleKz ?? this.titleKz,
    description: description ?? this.description,
    descriptionRu: descriptionRu ?? this.descriptionRu,
    descriptionKz: descriptionKz ?? this.descriptionKz,
    date: date ?? this.date,
    time: time ?? this.time,
    location: location ?? this.location,
    locationRu: locationRu ?? this.locationRu,
    locationKz: locationKz ?? this.locationKz,
    category: category ?? this.category,
    image: image,
    capacity: capacity ?? this.capacity,
    registered: registered,
    organizerId: organizerId,
    organizerName: organizerName,
    rating: rating,
    totalRatings: totalRatings,
    isFavorite: isFavorite ?? this.isFavorite,
  );
}

class UserModel {
  final String name;
  final String email;
  final String role; // 'student' | 'organizer'

  const UserModel({required this.name, required this.email, required this.role});

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
