class EventModel {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final String category;
  final int capacity;
  final List<dynamic> bookedSeats;
  final String status;
  final String createdBy;
  final double price;
  final String imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String formattedDate;
  final int availableSeats;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.category,
    required this.capacity,
    required this.bookedSeats,
    required this.status,
    required this.createdBy,
    required this.price,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.formattedDate,
    required this.availableSeats,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json["_id"] ?? '',
      title: json["title"] ?? '',
      description: json["description"] ?? '',
      date: DateTime.parse(json["date"] ?? DateTime.now().toString()),
      time: json["time"] ?? '',
      location: json["location"] ?? '',
      category: json["category"] ?? '',
      capacity: json["capacity"] ?? 0,
      bookedSeats: json["booked_seats"] ?? [],
      status: json["status"] ?? '',
      createdBy: json["created_by"] ?? '',
      price: (json["price"] ?? 0).toDouble(),
      imageUrl: json["image_url"] ?? '',
      createdAt: DateTime.parse(json["createdAt"] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json["updatedAt"] ?? DateTime.now().toString()),
      formattedDate: json["formatted_date"] ?? '',
      availableSeats: json["available_seats"] ?? 0,
    );
  }
}
