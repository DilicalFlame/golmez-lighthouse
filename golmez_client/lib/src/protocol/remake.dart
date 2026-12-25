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

abstract class Remake
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Remake._({
    required this.who,
    required this.title,
    this.score,
    required this.at,
  });

  factory Remake({
    required String who,
    required String title,
    int? score,
    required DateTime at,
  }) = _RemakeImpl;

  factory Remake.fromJson(Map<String, dynamic> jsonSerialization) {
    return Remake(
      who: jsonSerialization['who'] as String,
      title: jsonSerialization['title'] as String,
      score: jsonSerialization['score'] as int?,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  /// Somebody made one of my plans again.
  String who;

  String title;

  int? score;

  DateTime at;

  /// Returns a shallow copy of this [Remake]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Remake copyWith({
    String? who,
    String? title,
    int? score,
    DateTime? at,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Remake',
      'who': who,
      'title': title,
      if (score != null) 'score': score,
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Remake',
      'who': who,
      'title': title,
      if (score != null) 'score': score,
      'at': at.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RemakeImpl extends Remake {
  _RemakeImpl({
    required String who,
    required String title,
    int? score,
    required DateTime at,
  }) : super._(
         who: who,
         title: title,
         score: score,
         at: at,
       );

  /// Returns a shallow copy of this [Remake]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Remake copyWith({
    String? who,
    String? title,
    Object? score = _Undefined,
    DateTime? at,
  }) {
    return Remake(
      who: who ?? this.who,
      title: title ?? this.title,
      score: score is int? ? score : this.score,
      at: at ?? this.at,
    );
  }
}
