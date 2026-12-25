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

abstract class SentChit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SentChit._({
    required this.id,
    required this.playerId,
    required this.nickname,
    required this.text,
  });

  factory SentChit({
    required int id,
    required int playerId,
    required String nickname,
    required String text,
  }) = _SentChitImpl;

  factory SentChit.fromJson(Map<String, dynamic> jsonSerialization) {
    return SentChit(
      id: jsonSerialization['id'] as int,
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      text: jsonSerialization['text'] as String,
    );
  }

  int id;

  int playerId;

  String nickname;

  String text;

  /// Returns a shallow copy of this [SentChit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SentChit copyWith({
    int? id,
    int? playerId,
    String? nickname,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SentChit',
      'id': id,
      'playerId': playerId,
      'nickname': nickname,
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SentChit',
      'id': id,
      'playerId': playerId,
      'nickname': nickname,
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SentChitImpl extends SentChit {
  _SentChitImpl({
    required int id,
    required int playerId,
    required String nickname,
    required String text,
  }) : super._(
         id: id,
         playerId: playerId,
         nickname: nickname,
         text: text,
       );

  /// Returns a shallow copy of this [SentChit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SentChit copyWith({
    int? id,
    int? playerId,
    String? nickname,
    String? text,
  }) {
    return SentChit(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      text: text ?? this.text,
    );
  }
}
