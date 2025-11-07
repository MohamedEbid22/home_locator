class PlaceEntity {
  final String name;
  final String? placeId;

  const PlaceEntity({required this.name, this.placeId});

  PlaceEntity copyWith({String? name, String? placeId}) =>
      PlaceEntity(name: name ?? this.name, placeId: placeId ?? this.placeId);
}
