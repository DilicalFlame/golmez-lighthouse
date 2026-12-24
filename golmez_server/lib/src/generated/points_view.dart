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
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:serverpod/serverpod.dart' as _is;

abstract class PointsView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PointsView._({
    required this.playerId,
    required this.total,
    required this.chits,
    required this.chitWarmths,
    required this.inPlan,
    required this.builds,
    required this.poured,
    required this.title,
    bool? voice,
  }) : voice = voice ?? false;

  factory PointsView({
    required int playerId,
    required int total,
    required int chits,
    required List<int> chitWarmths,
    required int inPlan,
    required int builds,
    required int poured,
    required String title,
    bool? voice,
  }) = _PointsViewImpl;

  factory PointsView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PointsView(
      playerId: jsonSerialization['playerId'] as int,
      total: jsonSerialization['total'] as int,
      chits: jsonSerialization['chits'] as int,
      chitWarmths: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['chitWarmths'],
      ),
      inPlan: jsonSerialization['inPlan'] as int,
      builds: jsonSerialization['builds'] as int,
      poured: jsonSerialization['poured'] as int,
      title: jsonSerialization['title'] as String,
      voice: jsonSerialization['voice'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['voice']),
    );
  }

  int playerId;

  int total;

  int chits;

  List<int> chitWarmths;

  int inPlan;

  int builds;

  int poured;

  String title;

  bool voice;

  /// Returns a shallow copy of this [PointsView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PointsView copyWith({
    int? playerId,
    int? total,
    int? chits,
    List<int>? chitWarmths,
    int? inPlan,
    int? builds,
    int? poured,
    String? title,
    bool? voice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PointsView',
      'playerId': playerId,
      'total': total,
      'chits': chits,
      'chitWarmths': chitWarmths.toJson(),
      'inPlan': inPlan,
      'builds': builds,
      'poured': poured,
      'title': title,
      'voice': voice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PointsView',
      'playerId': playerId,
      'total': total,
      'chits': chits,
      'chitWarmths': chitWarmths.toJson(),
      'inPlan': inPlan,
      'builds': builds,
      'poured': poured,
      'title': title,
      'voice': voice,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PointsViewImpl extends PointsView {
  _PointsViewImpl({
    required int playerId,
    required int total,
    required int chits,
    required List<int> chitWarmths,
    required int inPlan,
    required int builds,
    required int poured,
    required String title,
    bool? voice,
  }) : super._(
         playerId: playerId,
         total: total,
         chits: chits,
         chitWarmths: chitWarmths,
         inPlan: inPlan,
         builds: builds,
         poured: poured,
         title: title,
         voice: voice,
       );

  /// Returns a shallow copy of this [PointsView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PointsView copyWith({
    int? playerId,
    int? total,
    int? chits,
    List<int>? chitWarmths,
    int? inPlan,
    int? builds,
    int? poured,
    String? title,
    bool? voice,
  }) {
    return PointsView(
      playerId: playerId ?? this.playerId,
      total: total ?? this.total,
      chits: chits ?? this.chits,
      chitWarmths: chitWarmths ?? this.chitWarmths.map((e0) => e0).toList(),
      inPlan: inPlan ?? this.inPlan,
      builds: builds ?? this.builds,
      poured: poured ?? this.poured,
      title: title ?? this.title,
      voice: voice ?? this.voice,
    );
  }
}
