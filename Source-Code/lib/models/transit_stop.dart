class TransitStop {
  const TransitStop({
    required this.id,
    required this.name,
    required this.area,
    required this.sequence,
    required this.transferInfo,
    required this.arrivalNote,
  });

  final String id;
  final String name;
  final String area;
  final int sequence;
  final String transferInfo;
  final String arrivalNote;

  TransitStop copyWith({
    String? id,
    String? name,
    String? area,
    int? sequence,
    String? transferInfo,
    String? arrivalNote,
  }) {
    return TransitStop(
      id: id ?? this.id,
      name: name ?? this.name,
      area: area ?? this.area,
      sequence: sequence ?? this.sequence,
      transferInfo: transferInfo ?? this.transferInfo,
      arrivalNote: arrivalNote ?? this.arrivalNote,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'area': area,
        'sequence': sequence,
        'transferInfo': transferInfo,
        'arrivalNote': arrivalNote,
      };

  factory TransitStop.fromJson(Map<String, dynamic> json) {
    return TransitStop(
      id: json['id'] as String,
      name: json['name'] as String,
      area: json['area'] as String,
      sequence: json['sequence'] as int,
      transferInfo: json['transferInfo'] as String,
      arrivalNote: json['arrivalNote'] as String,
    );
  }
}
