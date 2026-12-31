import 'transit_stop.dart';

class TransitRoute {
  const TransitRoute({
    required this.id,
    required this.name,
    required this.lineCode,
    required this.mode,
    required this.origin,
    required this.destination,
    required this.colorHex,
    required this.isFavorite,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.stops,
  });

  final String id;
  final String name;
  final String lineCode;
  final String mode;
  final String origin;
  final String destination;
  final int colorHex;
  final bool isFavorite;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<TransitStop> stops;

  TransitRoute copyWith({
    String? id,
    String? name,
    String? lineCode,
    String? mode,
    String? origin,
    String? destination,
    int? colorHex,
    bool? isFavorite,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<TransitStop>? stops,
  }) {
    return TransitRoute(
      id: id ?? this.id,
      name: name ?? this.name,
      lineCode: lineCode ?? this.lineCode,
      mode: mode ?? this.mode,
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      colorHex: colorHex ?? this.colorHex,
      isFavorite: isFavorite ?? this.isFavorite,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      stops: stops ?? this.stops,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'lineCode': lineCode,
        'mode': mode,
        'origin': origin,
        'destination': destination,
        'colorHex': colorHex,
        'isFavorite': isFavorite,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'stops': stops.map((stop) => stop.toJson()).toList(),
      };

  factory TransitRoute.fromJson(Map<String, dynamic> json) {
    return TransitRoute(
      id: json['id'] as String,
      name: json['name'] as String,
      lineCode: json['lineCode'] as String,
      mode: json['mode'] as String,
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      colorHex: json['colorHex'] as int,
      isFavorite: json['isFavorite'] as bool,
      notes: json['notes'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      stops: (json['stops'] as List<dynamic>)
          .map((stop) => TransitStop.fromJson(stop as Map<String, dynamic>))
          .toList(),
    );
  }
}
