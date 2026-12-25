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
import 'circle_seat.dart' as _iho08cn5;
import 'plan.dart' as _ipaifbkf;
import 'topic_card.dart' as _ix72jbte;

abstract class CircleView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CircleView._({
    required this.id,
    required this.name,
    required this.code,
    required this.people,
    required this.topic,
    required this.sat,
    required this.shelf,
  });

  factory CircleView({
    required int id,
    required String name,
    required String code,
    required List<_iho08cn5.CircleSeat> people,
    required _ix72jbte.TopicCard topic,
    required int sat,
    required List<_ipaifbkf.Plan> shelf,
  }) = _CircleViewImpl;

  factory CircleView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CircleView(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      people: _i3xxop22.Protocol().deserialize<List<_iho08cn5.CircleSeat>>(
        jsonSerialization['people'],
      ),
      topic: _i3xxop22.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['topic'],
      ),
      sat: jsonSerialization['sat'] as int,
      shelf: _i3xxop22.Protocol().deserialize<List<_ipaifbkf.Plan>>(
        jsonSerialization['shelf'],
      ),
    );
  }

  int id;

  String name;

  String code;

  List<_iho08cn5.CircleSeat> people;

  /// The same topic for the whole week, and how many have sat with it.
  _ix72jbte.TopicCard topic;

  int sat;

  /// Plans two members made, if they are mine or public.
  List<_ipaifbkf.Plan> shelf;

  /// Returns a shallow copy of this [CircleView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CircleView copyWith({
    int? id,
    String? name,
    String? code,
    List<_iho08cn5.CircleSeat>? people,
    _ix72jbte.TopicCard? topic,
    int? sat,
    List<_ipaifbkf.Plan>? shelf,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CircleView',
      'id': id,
      'name': name,
      'code': code,
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'topic': topic.toJson(),
      'sat': sat,
      'shelf': shelf.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CircleView',
      'id': id,
      'name': name,
      'code': code,
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'topic': topic.toJsonForProtocol(),
      'sat': sat,
      'shelf': shelf.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CircleViewImpl extends CircleView {
  _CircleViewImpl({
    required int id,
    required String name,
    required String code,
    required List<_iho08cn5.CircleSeat> people,
    required _ix72jbte.TopicCard topic,
    required int sat,
    required List<_ipaifbkf.Plan> shelf,
  }) : super._(
         id: id,
         name: name,
         code: code,
         people: people,
         topic: topic,
         sat: sat,
         shelf: shelf,
       );

  /// Returns a shallow copy of this [CircleView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CircleView copyWith({
    int? id,
    String? name,
    String? code,
    List<_iho08cn5.CircleSeat>? people,
    _ix72jbte.TopicCard? topic,
    int? sat,
    List<_ipaifbkf.Plan>? shelf,
  }) {
    return CircleView(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      topic: topic ?? this.topic.copyWith(),
      sat: sat ?? this.sat,
      shelf: shelf ?? this.shelf.map((e0) => e0.copyWith()).toList(),
    );
  }
}
