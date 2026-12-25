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
import 'chit_kind.dart' as _ikut2djy;

abstract class Turn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Turn._({
    required this.id,
    this.playerId,
    bool? byTota,
    required this.startedMs,
    this.kind,
    this.text,
    bool? byHand,
    this.words,
    this.buildOnId,
    bool? typed,
    int? seconds,
    this.chitId,
  }) : byTota = byTota ?? false,
       byHand = byHand ?? false,
       typed = typed ?? false,
       seconds = seconds ?? 0;

  factory Turn({
    required int id,
    int? playerId,
    bool? byTota,
    required int startedMs,
    _ikut2djy.ChitKind? kind,
    String? text,
    bool? byHand,
    String? words,
    int? buildOnId,
    bool? typed,
    int? seconds,
    int? chitId,
  }) = _TurnImpl;

  factory Turn.fromJson(Map<String, dynamic> jsonSerialization) {
    return Turn(
      id: jsonSerialization['id'] as int,
      playerId: jsonSerialization['playerId'] as int?,
      byTota: jsonSerialization['byTota'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['byTota']),
      startedMs: jsonSerialization['startedMs'] as int,
      kind: jsonSerialization['kind'] == null
          ? null
          : _ikut2djy.ChitKind.fromJson((jsonSerialization['kind'] as String)),
      text: jsonSerialization['text'] as String?,
      byHand: jsonSerialization['byHand'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['byHand']),
      words: jsonSerialization['words'] as String?,
      buildOnId: jsonSerialization['buildOnId'] as int?,
      typed: jsonSerialization['typed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['typed']),
      seconds: jsonSerialization['seconds'] as int?,
      chitId: jsonSerialization['chitId'] as int?,
    );
  }

  int id;

  int? playerId;

  bool byTota;

  int startedMs;

  _ikut2djy.ChitKind? kind;

  String? text;

  /// The scribe could not write the chit, so the speaker does.
  bool byHand;

  String? words;

  int? buildOnId;

  bool typed;

  int seconds;

  int? chitId;

  /// Returns a shallow copy of this [Turn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Turn copyWith({
    int? id,
    int? playerId,
    bool? byTota,
    int? startedMs,
    _ikut2djy.ChitKind? kind,
    String? text,
    bool? byHand,
    String? words,
    int? buildOnId,
    bool? typed,
    int? seconds,
    int? chitId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Turn',
      'id': id,
      if (playerId != null) 'playerId': playerId,
      'byTota': byTota,
      'startedMs': startedMs,
      if (kind != null) 'kind': kind?.toJson(),
      if (text != null) 'text': text,
      'byHand': byHand,
      if (words != null) 'words': words,
      if (buildOnId != null) 'buildOnId': buildOnId,
      'typed': typed,
      'seconds': seconds,
      if (chitId != null) 'chitId': chitId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Turn',
      'id': id,
      if (playerId != null) 'playerId': playerId,
      'byTota': byTota,
      'startedMs': startedMs,
      if (kind != null) 'kind': kind?.toJson(),
      if (text != null) 'text': text,
      'byHand': byHand,
      if (words != null) 'words': words,
      if (buildOnId != null) 'buildOnId': buildOnId,
      'typed': typed,
      'seconds': seconds,
      if (chitId != null) 'chitId': chitId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TurnImpl extends Turn {
  _TurnImpl({
    required int id,
    int? playerId,
    bool? byTota,
    required int startedMs,
    _ikut2djy.ChitKind? kind,
    String? text,
    bool? byHand,
    String? words,
    int? buildOnId,
    bool? typed,
    int? seconds,
    int? chitId,
  }) : super._(
         id: id,
         playerId: playerId,
         byTota: byTota,
         startedMs: startedMs,
         kind: kind,
         text: text,
         byHand: byHand,
         words: words,
         buildOnId: buildOnId,
         typed: typed,
         seconds: seconds,
         chitId: chitId,
       );

  /// Returns a shallow copy of this [Turn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Turn copyWith({
    int? id,
    Object? playerId = _Undefined,
    bool? byTota,
    int? startedMs,
    Object? kind = _Undefined,
    Object? text = _Undefined,
    bool? byHand,
    Object? words = _Undefined,
    Object? buildOnId = _Undefined,
    bool? typed,
    int? seconds,
    Object? chitId = _Undefined,
  }) {
    return Turn(
      id: id ?? this.id,
      playerId: playerId is int? ? playerId : this.playerId,
      byTota: byTota ?? this.byTota,
      startedMs: startedMs ?? this.startedMs,
      kind: kind is _ikut2djy.ChitKind? ? kind : this.kind,
      text: text is String? ? text : this.text,
      byHand: byHand ?? this.byHand,
      words: words is String? ? words : this.words,
      buildOnId: buildOnId is int? ? buildOnId : this.buildOnId,
      typed: typed ?? this.typed,
      seconds: seconds ?? this.seconds,
      chitId: chitId is int? ? chitId : this.chitId,
    );
  }
}
