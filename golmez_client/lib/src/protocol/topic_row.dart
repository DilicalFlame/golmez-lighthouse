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
import 'topic_card.dart' as _ix72jbte;
import 'topic_state.dart' as _ipm56fv9;

abstract class TopicRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TopicRow._({
    this.id,
    required this.text,
    required this.card,
    required this.state,
    required this.approvals,
    int? plays,
    int? skips,
  }) : plays = plays ?? 0,
       skips = skips ?? 0;

  factory TopicRow({
    int? id,
    required String text,
    required _ix72jbte.TopicCard card,
    required _ipm56fv9.TopicState state,
    required List<int> approvals,
    int? plays,
    int? skips,
  }) = _TopicRowImpl;

  factory TopicRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopicRow(
      id: jsonSerialization['id'] as int?,
      text: jsonSerialization['text'] as String,
      card: _i3xxop22.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['card'],
      ),
      state: _ipm56fv9.TopicState.fromJson(
        (jsonSerialization['state'] as String),
      ),
      approvals: _i3xxop22.Protocol().deserialize<List<int>>(
        jsonSerialization['approvals'],
      ),
      plays: jsonSerialization['plays'] as int?,
      skips: jsonSerialization['skips'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String text;

  _ix72jbte.TopicCard card;

  _ipm56fv9.TopicState state;

  /// Keepers who agreed. A World topic needs two.
  List<int> approvals;

  int plays;

  int skips;

  /// Returns a shallow copy of this [TopicRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TopicRow copyWith({
    int? id,
    String? text,
    _ix72jbte.TopicCard? card,
    _ipm56fv9.TopicState? state,
    List<int>? approvals,
    int? plays,
    int? skips,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopicRow',
      if (id != null) 'id': id,
      'text': text,
      'card': card.toJson(),
      'state': state.toJson(),
      'approvals': approvals.toJson(),
      'plays': plays,
      'skips': skips,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopicRow',
      if (id != null) 'id': id,
      'text': text,
      'card': card.toJsonForProtocol(),
      'state': state.toJson(),
      'approvals': approvals.toJson(),
      'plays': plays,
      'skips': skips,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TopicRowImpl extends TopicRow {
  _TopicRowImpl({
    int? id,
    required String text,
    required _ix72jbte.TopicCard card,
    required _ipm56fv9.TopicState state,
    required List<int> approvals,
    int? plays,
    int? skips,
  }) : super._(
         id: id,
         text: text,
         card: card,
         state: state,
         approvals: approvals,
         plays: plays,
         skips: skips,
       );

  /// Returns a shallow copy of this [TopicRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TopicRow copyWith({
    Object? id = _Undefined,
    String? text,
    _ix72jbte.TopicCard? card,
    _ipm56fv9.TopicState? state,
    List<int>? approvals,
    int? plays,
    int? skips,
  }) {
    return TopicRow(
      id: id is int? ? id : this.id,
      text: text ?? this.text,
      card: card ?? this.card.copyWith(),
      state: state ?? this.state,
      approvals: approvals ?? this.approvals.map((e0) => e0).toList(),
      plays: plays ?? this.plays,
      skips: skips ?? this.skips,
    );
  }
}
