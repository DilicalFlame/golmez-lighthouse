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

abstract class UsageDay
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UsageDay._({
    this.id,
    required this.day,
    int? seconds,
    int? readings,
  }) : seconds = seconds ?? 0,
       readings = readings ?? 0;

  factory UsageDay({
    int? id,
    required String day,
    int? seconds,
    int? readings,
  }) = _UsageDayImpl;

  factory UsageDay.fromJson(Map<String, dynamic> jsonSerialization) {
    return UsageDay(
      id: jsonSerialization['id'] as int?,
      day: jsonSerialization['day'] as String,
      seconds: jsonSerialization['seconds'] as int?,
      readings: jsonSerialization['readings'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// As 2026-12-25, in India's time.
  String day;

  int seconds;

  int readings;

  /// Returns a shallow copy of this [UsageDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UsageDay copyWith({
    int? id,
    String? day,
    int? seconds,
    int? readings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UsageDay',
      if (id != null) 'id': id,
      'day': day,
      'seconds': seconds,
      'readings': readings,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UsageDay',
      if (id != null) 'id': id,
      'day': day,
      'seconds': seconds,
      'readings': readings,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UsageDayImpl extends UsageDay {
  _UsageDayImpl({
    int? id,
    required String day,
    int? seconds,
    int? readings,
  }) : super._(
         id: id,
         day: day,
         seconds: seconds,
         readings: readings,
       );

  /// Returns a shallow copy of this [UsageDay]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UsageDay copyWith({
    Object? id = _Undefined,
    String? day,
    int? seconds,
    int? readings,
  }) {
    return UsageDay(
      id: id is int? ? id : this.id,
      day: day ?? this.day,
      seconds: seconds ?? this.seconds,
      readings: readings ?? this.readings,
    );
  }
}
