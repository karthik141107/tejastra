/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class EarthquakeEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EarthquakeEvent._({
    this.id,
    required this.eventDate,
    required this.magnitude,
    required this.depthKm,
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.source,
  });

  factory EarthquakeEvent({
    int? id,
    required DateTime eventDate,
    required double magnitude,
    required double depthKm,
    required double latitude,
    required double longitude,
    required String locationName,
    required String source,
  }) = _EarthquakeEventImpl;

  factory EarthquakeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return EarthquakeEvent(
      id: jsonSerialization['id'] as int?,
      eventDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      magnitude: (jsonSerialization['magnitude'] as num).toDouble(),
      depthKm: (jsonSerialization['depthKm'] as num).toDouble(),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      locationName: jsonSerialization['locationName'] as String,
      source: jsonSerialization['source'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  DateTime eventDate;

  double magnitude;

  double depthKm;

  double latitude;

  double longitude;

  String locationName;

  String source;

  /// Returns a shallow copy of this [EarthquakeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EarthquakeEvent copyWith({
    int? id,
    DateTime? eventDate,
    double? magnitude,
    double? depthKm,
    double? latitude,
    double? longitude,
    String? locationName,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EarthquakeEvent',
      if (id != null) 'id': id,
      'eventDate': eventDate.toJson(),
      'magnitude': magnitude,
      'depthKm': depthKm,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EarthquakeEvent',
      if (id != null) 'id': id,
      'eventDate': eventDate.toJson(),
      'magnitude': magnitude,
      'depthKm': depthKm,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'source': source,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EarthquakeEventImpl extends EarthquakeEvent {
  _EarthquakeEventImpl({
    int? id,
    required DateTime eventDate,
    required double magnitude,
    required double depthKm,
    required double latitude,
    required double longitude,
    required String locationName,
    required String source,
  }) : super._(
         id: id,
         eventDate: eventDate,
         magnitude: magnitude,
         depthKm: depthKm,
         latitude: latitude,
         longitude: longitude,
         locationName: locationName,
         source: source,
       );

  /// Returns a shallow copy of this [EarthquakeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EarthquakeEvent copyWith({
    Object? id = _Undefined,
    DateTime? eventDate,
    double? magnitude,
    double? depthKm,
    double? latitude,
    double? longitude,
    String? locationName,
    String? source,
  }) {
    return EarthquakeEvent(
      id: id is int? ? id : this.id,
      eventDate: eventDate ?? this.eventDate,
      magnitude: magnitude ?? this.magnitude,
      depthKm: depthKm ?? this.depthKm,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
      source: source ?? this.source,
    );
  }
}
