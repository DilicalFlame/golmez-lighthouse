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

abstract class NoteItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NoteItem._({
    required this.id,
    required this.kind,
    required this.text,
  });

  factory NoteItem({
    required int id,
    required _ikut2djy.ChitKind kind,
    required String text,
  }) = _NoteItemImpl;

  factory NoteItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoteItem(
      id: jsonSerialization['id'] as int,
      kind: _ikut2djy.ChitKind.fromJson((jsonSerialization['kind'] as String)),
      text: jsonSerialization['text'] as String,
    );
  }

  int id;

  _ikut2djy.ChitKind kind;

  String text;

  /// Returns a shallow copy of this [NoteItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NoteItem copyWith({
    int? id,
    _ikut2djy.ChitKind? kind,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoteItem',
      'id': id,
      'kind': kind.toJson(),
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoteItem',
      'id': id,
      'kind': kind.toJson(),
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NoteItemImpl extends NoteItem {
  _NoteItemImpl({
    required int id,
    required _ikut2djy.ChitKind kind,
    required String text,
  }) : super._(
         id: id,
         kind: kind,
         text: text,
       );

  /// Returns a shallow copy of this [NoteItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NoteItem copyWith({
    int? id,
    _ikut2djy.ChitKind? kind,
    String? text,
  }) {
    return NoteItem(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      text: text ?? this.text,
    );
  }
}
