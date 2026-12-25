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
import 'package:golmez_client/src/protocol/protocol.dart' as _i3xxop22;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'phase.dart' as _i5289tap;
import 'seat_view.dart' as _i0nmdhhy;
import 'topic_size.dart' as _iktbengr;

abstract class SittingPeek
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SittingPeek._({
    required this.sittingId,
    required this.code,
    required this.people,
    this.topic,
    required this.full,
    required this.phase,
    this.hallId,
    this.size,
    int? watching,
  }) : watching = watching ?? 0;

  factory SittingPeek({
    required int sittingId,
    required String code,
    required List<_i0nmdhhy.SeatView> people,
    String? topic,
    required bool full,
    required _i5289tap.Phase phase,
    int? hallId,
    _iktbengr.TopicSize? size,
    int? watching,
  }) = _SittingPeekImpl;

  factory SittingPeek.fromJson(Map<String, dynamic> jsonSerialization) {
    return SittingPeek(
      sittingId: jsonSerialization['sittingId'] as int,
      code: jsonSerialization['code'] as String,
      people: _i3xxop22.Protocol().deserialize<List<_i0nmdhhy.SeatView>>(
        jsonSerialization['people'],
      ),
      topic: jsonSerialization['topic'] as String?,
      full: _isc.BoolJsonExtension.fromJson(jsonSerialization['full']),
      phase: _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      hallId: jsonSerialization['hallId'] as int?,
      size: jsonSerialization['size'] == null
          ? null
          : _iktbengr.TopicSize.fromJson((jsonSerialization['size'] as String)),
      watching: jsonSerialization['watching'] as int?,
    );
  }

  int sittingId;

  String code;

  List<_i0nmdhhy.SeatView> people;

  String? topic;

  bool full;

  _i5289tap.Phase phase;

  int? hallId;

  _iktbengr.TopicSize? size;

  int watching;

  /// Returns a shallow copy of this [SittingPeek]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SittingPeek copyWith({
    int? sittingId,
    String? code,
    List<_i0nmdhhy.SeatView>? people,
    String? topic,
    bool? full,
    _i5289tap.Phase? phase,
    int? hallId,
    _iktbengr.TopicSize? size,
    int? watching,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SittingPeek',
      'sittingId': sittingId,
      'code': code,
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      if (topic != null) 'topic': topic,
      'full': full,
      'phase': phase.toJson(),
      if (hallId != null) 'hallId': hallId,
      if (size != null) 'size': size?.toJson(),
      'watching': watching,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SittingPeek',
      'sittingId': sittingId,
      'code': code,
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (topic != null) 'topic': topic,
      'full': full,
      'phase': phase.toJson(),
      if (hallId != null) 'hallId': hallId,
      if (size != null) 'size': size?.toJson(),
      'watching': watching,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SittingPeekImpl extends SittingPeek {
  _SittingPeekImpl({
    required int sittingId,
    required String code,
    required List<_i0nmdhhy.SeatView> people,
    String? topic,
    required bool full,
    required _i5289tap.Phase phase,
    int? hallId,
    _iktbengr.TopicSize? size,
    int? watching,
  }) : super._(
         sittingId: sittingId,
         code: code,
         people: people,
         topic: topic,
         full: full,
         phase: phase,
         hallId: hallId,
         size: size,
         watching: watching,
       );

  /// Returns a shallow copy of this [SittingPeek]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SittingPeek copyWith({
    int? sittingId,
    String? code,
    List<_i0nmdhhy.SeatView>? people,
    Object? topic = _Undefined,
    bool? full,
    _i5289tap.Phase? phase,
    Object? hallId = _Undefined,
    Object? size = _Undefined,
    int? watching,
  }) {
    return SittingPeek(
      sittingId: sittingId ?? this.sittingId,
      code: code ?? this.code,
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      topic: topic is String? ? topic : this.topic,
      full: full ?? this.full,
      phase: phase ?? this.phase,
      hallId: hallId is int? ? hallId : this.hallId,
      size: size is _iktbengr.TopicSize? ? size : this.size,
      watching: watching ?? this.watching,
    );
  }
}
