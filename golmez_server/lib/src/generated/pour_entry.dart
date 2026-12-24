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
import 'package:serverpod/serverpod.dart' as _is;

abstract class PourEntry
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PourEntry._({
    required this.playerId,
    required this.value,
  });

  factory PourEntry({
    required int playerId,
    required int value,
  }) = _PourEntryImpl;

  factory PourEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return PourEntry(
      playerId: jsonSerialization['playerId'] as int,
      value: jsonSerialization['value'] as int,
    );
  }

  /// Server only. Who poured what lives in memory until the glass fills, then it is forgotten.
  int playerId;

  int value;

  /// Returns a shallow copy of this [PourEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PourEntry copyWith({
    int? playerId,
    int? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PourEntry',
      'playerId': playerId,
      'value': value,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PourEntryImpl extends PourEntry {
  _PourEntryImpl({
    required int playerId,
    required int value,
  }) : super._(
         playerId: playerId,
         value: value,
       );

  /// Returns a shallow copy of this [PourEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PourEntry copyWith({
    int? playerId,
    int? value,
  }) {
    return PourEntry(
      playerId: playerId ?? this.playerId,
      value: value ?? this.value,
    );
  }
}
