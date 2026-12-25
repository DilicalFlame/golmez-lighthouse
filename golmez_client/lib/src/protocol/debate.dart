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

abstract class Debate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Debate._({
    this.aId,
    this.bId,
    required this.sideA,
    required this.sideB,
    required this.words,
    this.tableA,
    this.tableB,
    this.owlA,
    this.owlB,
    this.line,
  });

  factory Debate({
    int? aId,
    int? bId,
    required String sideA,
    required String sideB,
    required List<String> words,
    int? tableA,
    int? tableB,
    int? owlA,
    int? owlB,
    String? line,
  }) = _DebateImpl;

  factory Debate.fromJson(Map<String, dynamic> jsonSerialization) {
    return Debate(
      aId: jsonSerialization['aId'] as int?,
      bId: jsonSerialization['bId'] as int?,
      sideA: jsonSerialization['sideA'] as String,
      sideB: jsonSerialization['sideB'] as String,
      words: _i3xxop22.Protocol().deserialize<List<String>>(
        jsonSerialization['words'],
      ),
      tableA: jsonSerialization['tableA'] as int?,
      tableB: jsonSerialization['tableB'] as int?,
      owlA: jsonSerialization['owlA'] as int?,
      owlB: jsonSerialization['owlB'] as int?,
      line: jsonSerialization['line'] as String?,
    );
  }

  /// A Sprint Debate. A speaks first. The numbers stay empty until the end.
  int? aId;

  int? bId;

  String sideA;

  String sideB;

  List<String> words;

  int? tableA;

  int? tableB;

  int? owlA;

  int? owlB;

  String? line;

  /// Returns a shallow copy of this [Debate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Debate copyWith({
    int? aId,
    int? bId,
    String? sideA,
    String? sideB,
    List<String>? words,
    int? tableA,
    int? tableB,
    int? owlA,
    int? owlB,
    String? line,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Debate',
      if (aId != null) 'aId': aId,
      if (bId != null) 'bId': bId,
      'sideA': sideA,
      'sideB': sideB,
      'words': words.toJson(),
      if (tableA != null) 'tableA': tableA,
      if (tableB != null) 'tableB': tableB,
      if (owlA != null) 'owlA': owlA,
      if (owlB != null) 'owlB': owlB,
      if (line != null) 'line': line,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Debate',
      if (aId != null) 'aId': aId,
      if (bId != null) 'bId': bId,
      'sideA': sideA,
      'sideB': sideB,
      'words': words.toJson(),
      if (tableA != null) 'tableA': tableA,
      if (tableB != null) 'tableB': tableB,
      if (owlA != null) 'owlA': owlA,
      if (owlB != null) 'owlB': owlB,
      if (line != null) 'line': line,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DebateImpl extends Debate {
  _DebateImpl({
    int? aId,
    int? bId,
    required String sideA,
    required String sideB,
    required List<String> words,
    int? tableA,
    int? tableB,
    int? owlA,
    int? owlB,
    String? line,
  }) : super._(
         aId: aId,
         bId: bId,
         sideA: sideA,
         sideB: sideB,
         words: words,
         tableA: tableA,
         tableB: tableB,
         owlA: owlA,
         owlB: owlB,
         line: line,
       );

  /// Returns a shallow copy of this [Debate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Debate copyWith({
    Object? aId = _Undefined,
    Object? bId = _Undefined,
    String? sideA,
    String? sideB,
    List<String>? words,
    Object? tableA = _Undefined,
    Object? tableB = _Undefined,
    Object? owlA = _Undefined,
    Object? owlB = _Undefined,
    Object? line = _Undefined,
  }) {
    return Debate(
      aId: aId is int? ? aId : this.aId,
      bId: bId is int? ? bId : this.bId,
      sideA: sideA ?? this.sideA,
      sideB: sideB ?? this.sideB,
      words: words ?? this.words.map((e0) => e0).toList(),
      tableA: tableA is int? ? tableA : this.tableA,
      tableB: tableB is int? ? tableB : this.tableB,
      owlA: owlA is int? ? owlA : this.owlA,
      owlB: owlB is int? ? owlB : this.owlB,
      line: line is String? ? line : this.line,
    );
  }
}
