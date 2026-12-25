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
import 'entry_view.dart' as _io0vojh4;
import 'plan.dart' as _ipaifbkf;

abstract class ProblemView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProblemView._({
    required this.id,
    required this.title,
    required this.by,
    required this.prize,
    required this.closesAt,
    required this.sent,
    required this.mine,
    this.winner,
    required this.reasons,
  });

  factory ProblemView({
    required int id,
    required String title,
    required String by,
    required String prize,
    required DateTime closesAt,
    required int sent,
    required List<_io0vojh4.EntryView> mine,
    _ipaifbkf.Plan? winner,
    required List<String> reasons,
  }) = _ProblemViewImpl;

  factory ProblemView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProblemView(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      by: jsonSerialization['by'] as String,
      prize: jsonSerialization['prize'] as String,
      closesAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['closesAt'],
      ),
      sent: jsonSerialization['sent'] as int,
      mine: _i3xxop22.Protocol().deserialize<List<_io0vojh4.EntryView>>(
        jsonSerialization['mine'],
      ),
      winner: jsonSerialization['winner'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_ipaifbkf.Plan>(
              jsonSerialization['winner'],
            ),
      reasons: _i3xxop22.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
    );
  }

  int id;

  String title;

  String by;

  String prize;

  DateTime closesAt;

  /// Plans that were sent.
  int sent;

  List<_io0vojh4.EntryView> mine;

  /// Everyone sees these once three people have decided.
  _ipaifbkf.Plan? winner;

  List<String> reasons;

  /// Returns a shallow copy of this [ProblemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProblemView copyWith({
    int? id,
    String? title,
    String? by,
    String? prize,
    DateTime? closesAt,
    int? sent,
    List<_io0vojh4.EntryView>? mine,
    _ipaifbkf.Plan? winner = const _UndefinedProblemView$winner(),
    List<String>? reasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProblemView',
      'id': id,
      'title': title,
      'by': by,
      'prize': prize,
      'closesAt': closesAt.toJson(),
      'sent': sent,
      'mine': mine.toJson(valueToJson: (v) => v.toJson()),
      if (winner != null) 'winner': winner?.toJson(),
      'reasons': reasons.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProblemView',
      'id': id,
      'title': title,
      'by': by,
      'prize': prize,
      'closesAt': closesAt.toJson(),
      'sent': sent,
      'mine': mine.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (winner != null) 'winner': winner?.toJsonForProtocol(),
      'reasons': reasons.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedProblemView$winner extends _isc.UndefinedSentinel
    implements _ipaifbkf.Plan {
  const _UndefinedProblemView$winner();
}

class _ProblemViewImpl extends ProblemView {
  _ProblemViewImpl({
    required int id,
    required String title,
    required String by,
    required String prize,
    required DateTime closesAt,
    required int sent,
    required List<_io0vojh4.EntryView> mine,
    _ipaifbkf.Plan? winner,
    required List<String> reasons,
  }) : super._(
         id: id,
         title: title,
         by: by,
         prize: prize,
         closesAt: closesAt,
         sent: sent,
         mine: mine,
         winner: winner,
         reasons: reasons,
       );

  /// Returns a shallow copy of this [ProblemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProblemView copyWith({
    int? id,
    String? title,
    String? by,
    String? prize,
    DateTime? closesAt,
    int? sent,
    List<_io0vojh4.EntryView>? mine,
    _ipaifbkf.Plan? winner = const _UndefinedProblemView$winner(),
    List<String>? reasons,
  }) {
    return ProblemView(
      id: id ?? this.id,
      title: title ?? this.title,
      by: by ?? this.by,
      prize: prize ?? this.prize,
      closesAt: closesAt ?? this.closesAt,
      sent: sent ?? this.sent,
      mine: mine ?? this.mine.map((e0) => e0.copyWith()).toList(),
      winner: winner is _isc.UndefinedSentinel
          ? this.winner?.copyWith()
          : winner,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
    );
  }
}
