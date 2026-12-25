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

abstract class LineEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LineEntry._({
    this.playerId,
    required this.askedMs,
    int? presses,
    this.pressedIn,
    this.buildOnId,
    this.noteId,
    this.kind,
    this.text,
  }) : presses = presses ?? 1;

  factory LineEntry({
    int? playerId,
    required int askedMs,
    int? presses,
    int? pressedIn,
    int? buildOnId,
    int? noteId,
    _ikut2djy.ChitKind? kind,
    String? text,
  }) = _LineEntryImpl;

  factory LineEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LineEntry(
      playerId: jsonSerialization['playerId'] as int?,
      askedMs: jsonSerialization['askedMs'] as int,
      presses: jsonSerialization['presses'] as int?,
      pressedIn: jsonSerialization['pressedIn'] as int?,
      buildOnId: jsonSerialization['buildOnId'] as int?,
      noteId: jsonSerialization['noteId'] as int?,
      kind: jsonSerialization['kind'] == null
          ? null
          : _ikut2djy.ChitKind.fromJson((jsonSerialization['kind'] as String)),
      text: jsonSerialization['text'] as String?,
    );
  }

  int? playerId;

  int askedMs;

  /// How often they pressed the button: once in each turn of somebody else.
  int presses;

  int? pressedIn;

  int? buildOnId;

  int? noteId;

  _ikut2djy.ChitKind? kind;

  String? text;

  /// Returns a shallow copy of this [LineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LineEntry copyWith({
    int? playerId,
    int? askedMs,
    int? presses,
    int? pressedIn,
    int? buildOnId,
    int? noteId,
    _ikut2djy.ChitKind? kind,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LineEntry',
      if (playerId != null) 'playerId': playerId,
      'askedMs': askedMs,
      'presses': presses,
      if (pressedIn != null) 'pressedIn': pressedIn,
      if (buildOnId != null) 'buildOnId': buildOnId,
      if (noteId != null) 'noteId': noteId,
      if (kind != null) 'kind': kind?.toJson(),
      if (text != null) 'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LineEntry',
      if (playerId != null) 'playerId': playerId,
      'askedMs': askedMs,
      'presses': presses,
      if (pressedIn != null) 'pressedIn': pressedIn,
      if (buildOnId != null) 'buildOnId': buildOnId,
      if (noteId != null) 'noteId': noteId,
      if (kind != null) 'kind': kind?.toJson(),
      if (text != null) 'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LineEntryImpl extends LineEntry {
  _LineEntryImpl({
    int? playerId,
    required int askedMs,
    int? presses,
    int? pressedIn,
    int? buildOnId,
    int? noteId,
    _ikut2djy.ChitKind? kind,
    String? text,
  }) : super._(
         playerId: playerId,
         askedMs: askedMs,
         presses: presses,
         pressedIn: pressedIn,
         buildOnId: buildOnId,
         noteId: noteId,
         kind: kind,
         text: text,
       );

  /// Returns a shallow copy of this [LineEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LineEntry copyWith({
    Object? playerId = _Undefined,
    int? askedMs,
    int? presses,
    Object? pressedIn = _Undefined,
    Object? buildOnId = _Undefined,
    Object? noteId = _Undefined,
    Object? kind = _Undefined,
    Object? text = _Undefined,
  }) {
    return LineEntry(
      playerId: playerId is int? ? playerId : this.playerId,
      askedMs: askedMs ?? this.askedMs,
      presses: presses ?? this.presses,
      pressedIn: pressedIn is int? ? pressedIn : this.pressedIn,
      buildOnId: buildOnId is int? ? buildOnId : this.buildOnId,
      noteId: noteId is int? ? noteId : this.noteId,
      kind: kind is _ikut2djy.ChitKind? ? kind : this.kind,
      text: text is String? ? text : this.text,
    );
  }
}
