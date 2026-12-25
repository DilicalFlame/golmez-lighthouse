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
import 'hall_peek.dart' as _ii1jwgr2;
import 'hall_seat.dart' as _ima82y7p;
import 'hall_stage.dart' as _iu59noo7;
import 'topic_card.dart' as _ix72jbte;

abstract class HallView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HallView._({
    required this.id,
    required this.code,
    required this.iHost,
    required this.topic,
    required this.stage,
    required this.count,
    required this.people,
    this.myTable,
    required this.tables,
    this.message,
    this.startsAt,
    this.expected,
    bool? swapped,
  }) : swapped = swapped ?? false;

  factory HallView({
    required int id,
    required String code,
    required bool iHost,
    required _ix72jbte.TopicCard topic,
    required _iu59noo7.HallStage stage,
    required int count,
    required List<_ima82y7p.HallSeat> people,
    int? myTable,
    required List<_ii1jwgr2.HallPeek> tables,
    String? message,
    DateTime? startsAt,
    int? expected,
    bool? swapped,
  }) = _HallViewImpl;

  factory HallView.fromJson(Map<String, dynamic> jsonSerialization) {
    return HallView(
      id: jsonSerialization['id'] as int,
      code: jsonSerialization['code'] as String,
      iHost: _isc.BoolJsonExtension.fromJson(jsonSerialization['iHost']),
      topic: _i3xxop22.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['topic'],
      ),
      stage: _iu59noo7.HallStage.fromJson(
        (jsonSerialization['stage'] as String),
      ),
      count: jsonSerialization['count'] as int,
      people: _i3xxop22.Protocol().deserialize<List<_ima82y7p.HallSeat>>(
        jsonSerialization['people'],
      ),
      myTable: jsonSerialization['myTable'] as int?,
      tables: _i3xxop22.Protocol().deserialize<List<_ii1jwgr2.HallPeek>>(
        jsonSerialization['tables'],
      ),
      message: jsonSerialization['message'] as String?,
      startsAt: jsonSerialization['startsAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startsAt']),
      expected: jsonSerialization['expected'] as int?,
      swapped: jsonSerialization['swapped'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['swapped']),
    );
  }

  int id;

  String code;

  bool iHost;

  _ix72jbte.TopicCard topic;

  _iu59noo7.HallStage stage;

  int count;

  /// Everyone while seating, and for the host. Later only my own table.
  List<_ima82y7p.HallSeat> people;

  int? myTable;

  List<_ii1jwgr2.HallPeek> tables;

  String? message;

  DateTime? startsAt;

  int? expected;

  /// Relay: half made plans have moved to the next table.
  bool swapped;

  /// Returns a shallow copy of this [HallView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HallView copyWith({
    int? id,
    String? code,
    bool? iHost,
    _ix72jbte.TopicCard? topic,
    _iu59noo7.HallStage? stage,
    int? count,
    List<_ima82y7p.HallSeat>? people,
    int? myTable,
    List<_ii1jwgr2.HallPeek>? tables,
    String? message,
    DateTime? startsAt = const _isc.$UndefinedDateTime(),
    int? expected,
    bool? swapped,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HallView',
      'id': id,
      'code': code,
      'iHost': iHost,
      'topic': topic.toJson(),
      'stage': stage.toJson(),
      'count': count,
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      if (myTable != null) 'myTable': myTable,
      'tables': tables.toJson(valueToJson: (v) => v.toJson()),
      if (message != null) 'message': message,
      if (startsAt != null) 'startsAt': startsAt?.toJson(),
      if (expected != null) 'expected': expected,
      'swapped': swapped,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HallView',
      'id': id,
      'code': code,
      'iHost': iHost,
      'topic': topic.toJsonForProtocol(),
      'stage': stage.toJson(),
      'count': count,
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (myTable != null) 'myTable': myTable,
      'tables': tables.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (message != null) 'message': message,
      if (startsAt != null) 'startsAt': startsAt?.toJson(),
      if (expected != null) 'expected': expected,
      'swapped': swapped,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HallViewImpl extends HallView {
  _HallViewImpl({
    required int id,
    required String code,
    required bool iHost,
    required _ix72jbte.TopicCard topic,
    required _iu59noo7.HallStage stage,
    required int count,
    required List<_ima82y7p.HallSeat> people,
    int? myTable,
    required List<_ii1jwgr2.HallPeek> tables,
    String? message,
    DateTime? startsAt,
    int? expected,
    bool? swapped,
  }) : super._(
         id: id,
         code: code,
         iHost: iHost,
         topic: topic,
         stage: stage,
         count: count,
         people: people,
         myTable: myTable,
         tables: tables,
         message: message,
         startsAt: startsAt,
         expected: expected,
         swapped: swapped,
       );

  /// Returns a shallow copy of this [HallView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HallView copyWith({
    int? id,
    String? code,
    bool? iHost,
    _ix72jbte.TopicCard? topic,
    _iu59noo7.HallStage? stage,
    int? count,
    List<_ima82y7p.HallSeat>? people,
    Object? myTable = _Undefined,
    List<_ii1jwgr2.HallPeek>? tables,
    Object? message = _Undefined,
    DateTime? startsAt = const _isc.$UndefinedDateTime(),
    Object? expected = _Undefined,
    bool? swapped,
  }) {
    return HallView(
      id: id ?? this.id,
      code: code ?? this.code,
      iHost: iHost ?? this.iHost,
      topic: topic ?? this.topic.copyWith(),
      stage: stage ?? this.stage,
      count: count ?? this.count,
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      myTable: myTable is int? ? myTable : this.myTable,
      tables: tables ?? this.tables.map((e0) => e0.copyWith()).toList(),
      message: message is String? ? message : this.message,
      startsAt: startsAt is _isc.UndefinedSentinel ? this.startsAt : startsAt,
      expected: expected is int? ? expected : this.expected,
      swapped: swapped ?? this.swapped,
    );
  }
}
