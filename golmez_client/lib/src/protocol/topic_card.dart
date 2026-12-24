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
import 'topic_size.dart' as _iktbengr;

abstract class TopicCard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TopicCard._({
    int? id,
    required this.text,
    this.soThat,
    required this.size,
    required this.affected,
    required this.done,
    bool? serious,
    this.byPlayerId,
  }) : id = id ?? 0,
       serious = serious ?? false;

  factory TopicCard({
    int? id,
    required String text,
    String? soThat,
    required _iktbengr.TopicSize size,
    required List<String> affected,
    required String done,
    bool? serious,
    int? byPlayerId,
  }) = _TopicCardImpl;

  factory TopicCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopicCard(
      id: jsonSerialization['id'] as int?,
      text: jsonSerialization['text'] as String,
      soThat: jsonSerialization['soThat'] as String?,
      size: _iktbengr.TopicSize.fromJson((jsonSerialization['size'] as String)),
      affected: _i3xxop22.Protocol().deserialize<List<String>>(
        jsonSerialization['affected'],
      ),
      done: jsonSerialization['done'] as String,
      serious: jsonSerialization['serious'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['serious']),
      byPlayerId: jsonSerialization['byPlayerId'] as int?,
    );
  }

  int id;

  String text;

  String? soThat;

  _iktbengr.TopicSize size;

  List<String> affected;

  String done;

  bool serious;

  int? byPlayerId;

  /// Returns a shallow copy of this [TopicCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TopicCard copyWith({
    int? id,
    String? text,
    String? soThat,
    _iktbengr.TopicSize? size,
    List<String>? affected,
    String? done,
    bool? serious,
    int? byPlayerId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopicCard',
      'id': id,
      'text': text,
      if (soThat != null) 'soThat': soThat,
      'size': size.toJson(),
      'affected': affected.toJson(),
      'done': done,
      'serious': serious,
      if (byPlayerId != null) 'byPlayerId': byPlayerId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopicCard',
      'id': id,
      'text': text,
      if (soThat != null) 'soThat': soThat,
      'size': size.toJson(),
      'affected': affected.toJson(),
      'done': done,
      'serious': serious,
      if (byPlayerId != null) 'byPlayerId': byPlayerId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TopicCardImpl extends TopicCard {
  _TopicCardImpl({
    int? id,
    required String text,
    String? soThat,
    required _iktbengr.TopicSize size,
    required List<String> affected,
    required String done,
    bool? serious,
    int? byPlayerId,
  }) : super._(
         id: id,
         text: text,
         soThat: soThat,
         size: size,
         affected: affected,
         done: done,
         serious: serious,
         byPlayerId: byPlayerId,
       );

  /// Returns a shallow copy of this [TopicCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TopicCard copyWith({
    int? id,
    String? text,
    Object? soThat = _Undefined,
    _iktbengr.TopicSize? size,
    List<String>? affected,
    String? done,
    bool? serious,
    Object? byPlayerId = _Undefined,
  }) {
    return TopicCard(
      id: id ?? this.id,
      text: text ?? this.text,
      soThat: soThat is String? ? soThat : this.soThat,
      size: size ?? this.size,
      affected: affected ?? this.affected.map((e0) => e0).toList(),
      done: done ?? this.done,
      serious: serious ?? this.serious,
      byPlayerId: byPlayerId is int? ? byPlayerId : this.byPlayerId,
    );
  }
}
