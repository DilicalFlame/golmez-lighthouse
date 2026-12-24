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

abstract class ChitView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChitView._({
    required this.id,
    this.authorId,
    bool? byTota,
    required this.kind,
    required this.text,
    this.buildOnId,
    this.warmth,
    int? pours,
    int? kept,
    bool? inTray,
    this.words,
    int? seconds,
    bool? typed,
  }) : byTota = byTota ?? false,
       pours = pours ?? 0,
       kept = kept ?? 0,
       inTray = inTray ?? false,
       seconds = seconds ?? 0,
       typed = typed ?? false;

  factory ChitView({
    required int id,
    int? authorId,
    bool? byTota,
    required _ikut2djy.ChitKind kind,
    required String text,
    int? buildOnId,
    int? warmth,
    int? pours,
    int? kept,
    bool? inTray,
    String? words,
    int? seconds,
    bool? typed,
  }) = _ChitViewImpl;

  factory ChitView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChitView(
      id: jsonSerialization['id'] as int,
      authorId: jsonSerialization['authorId'] as int?,
      byTota: jsonSerialization['byTota'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['byTota']),
      kind: _ikut2djy.ChitKind.fromJson((jsonSerialization['kind'] as String)),
      text: jsonSerialization['text'] as String,
      buildOnId: jsonSerialization['buildOnId'] as int?,
      warmth: jsonSerialization['warmth'] as int?,
      pours: jsonSerialization['pours'] as int?,
      kept: jsonSerialization['kept'] as int?,
      inTray: jsonSerialization['inTray'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['inTray']),
      words: jsonSerialization['words'] as String?,
      seconds: jsonSerialization['seconds'] as int?,
      typed: jsonSerialization['typed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['typed']),
    );
  }

  int id;

  int? authorId;

  bool byTota;

  _ikut2djy.ChitKind kind;

  String text;

  int? buildOnId;

  int? warmth;

  int pours;

  int kept;

  bool inTray;

  String? words;

  int seconds;

  bool typed;

  /// Returns a shallow copy of this [ChitView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChitView copyWith({
    int? id,
    int? authorId,
    bool? byTota,
    _ikut2djy.ChitKind? kind,
    String? text,
    int? buildOnId,
    int? warmth,
    int? pours,
    int? kept,
    bool? inTray,
    String? words,
    int? seconds,
    bool? typed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChitView',
      'id': id,
      if (authorId != null) 'authorId': authorId,
      'byTota': byTota,
      'kind': kind.toJson(),
      'text': text,
      if (buildOnId != null) 'buildOnId': buildOnId,
      if (warmth != null) 'warmth': warmth,
      'pours': pours,
      'kept': kept,
      'inTray': inTray,
      if (words != null) 'words': words,
      'seconds': seconds,
      'typed': typed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChitView',
      'id': id,
      if (authorId != null) 'authorId': authorId,
      'byTota': byTota,
      'kind': kind.toJson(),
      'text': text,
      if (buildOnId != null) 'buildOnId': buildOnId,
      if (warmth != null) 'warmth': warmth,
      'pours': pours,
      'kept': kept,
      'inTray': inTray,
      if (words != null) 'words': words,
      'seconds': seconds,
      'typed': typed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChitViewImpl extends ChitView {
  _ChitViewImpl({
    required int id,
    int? authorId,
    bool? byTota,
    required _ikut2djy.ChitKind kind,
    required String text,
    int? buildOnId,
    int? warmth,
    int? pours,
    int? kept,
    bool? inTray,
    String? words,
    int? seconds,
    bool? typed,
  }) : super._(
         id: id,
         authorId: authorId,
         byTota: byTota,
         kind: kind,
         text: text,
         buildOnId: buildOnId,
         warmth: warmth,
         pours: pours,
         kept: kept,
         inTray: inTray,
         words: words,
         seconds: seconds,
         typed: typed,
       );

  /// Returns a shallow copy of this [ChitView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChitView copyWith({
    int? id,
    Object? authorId = _Undefined,
    bool? byTota,
    _ikut2djy.ChitKind? kind,
    String? text,
    Object? buildOnId = _Undefined,
    Object? warmth = _Undefined,
    int? pours,
    int? kept,
    bool? inTray,
    Object? words = _Undefined,
    int? seconds,
    bool? typed,
  }) {
    return ChitView(
      id: id ?? this.id,
      authorId: authorId is int? ? authorId : this.authorId,
      byTota: byTota ?? this.byTota,
      kind: kind ?? this.kind,
      text: text ?? this.text,
      buildOnId: buildOnId is int? ? buildOnId : this.buildOnId,
      warmth: warmth is int? ? warmth : this.warmth,
      pours: pours ?? this.pours,
      kept: kept ?? this.kept,
      inTray: inTray ?? this.inTray,
      words: words is String? ? words : this.words,
      seconds: seconds ?? this.seconds,
      typed: typed ?? this.typed,
    );
  }
}
