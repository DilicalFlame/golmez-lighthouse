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
import 'plan.dart' as _ipaifbkf;

abstract class EntryView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  EntryView._({
    required this.id,
    required this.plan,
    required this.agreed,
    required this.need,
    required this.iAgreed,
    required this.sent,
    required this.votes,
    required this.iVoted,
  });

  factory EntryView({
    required int id,
    required _ipaifbkf.Plan plan,
    required int agreed,
    required int need,
    required bool iAgreed,
    required bool sent,
    required int votes,
    required bool iVoted,
  }) = _EntryViewImpl;

  factory EntryView.fromJson(Map<String, dynamic> jsonSerialization) {
    return EntryView(
      id: jsonSerialization['id'] as int,
      plan: _iz5htk8q.Protocol().deserialize<_ipaifbkf.Plan>(
        jsonSerialization['plan'],
      ),
      agreed: jsonSerialization['agreed'] as int,
      need: jsonSerialization['need'] as int,
      iAgreed: _is.BoolJsonExtension.fromJson(jsonSerialization['iAgreed']),
      sent: _is.BoolJsonExtension.fromJson(jsonSerialization['sent']),
      votes: jsonSerialization['votes'] as int,
      iVoted: _is.BoolJsonExtension.fromJson(jsonSerialization['iVoted']),
    );
  }

  int id;

  _ipaifbkf.Plan plan;

  int agreed;

  int need;

  bool iAgreed;

  bool sent;

  int votes;

  bool iVoted;

  /// Returns a shallow copy of this [EntryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EntryView copyWith({
    int? id,
    _ipaifbkf.Plan? plan,
    int? agreed,
    int? need,
    bool? iAgreed,
    bool? sent,
    int? votes,
    bool? iVoted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EntryView',
      'id': id,
      'plan': plan.toJson(),
      'agreed': agreed,
      'need': need,
      'iAgreed': iAgreed,
      'sent': sent,
      'votes': votes,
      'iVoted': iVoted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EntryView',
      'id': id,
      'plan': plan.toJsonForProtocol(),
      'agreed': agreed,
      'need': need,
      'iAgreed': iAgreed,
      'sent': sent,
      'votes': votes,
      'iVoted': iVoted,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _EntryViewImpl extends EntryView {
  _EntryViewImpl({
    required int id,
    required _ipaifbkf.Plan plan,
    required int agreed,
    required int need,
    required bool iAgreed,
    required bool sent,
    required int votes,
    required bool iVoted,
  }) : super._(
         id: id,
         plan: plan,
         agreed: agreed,
         need: need,
         iAgreed: iAgreed,
         sent: sent,
         votes: votes,
         iVoted: iVoted,
       );

  /// Returns a shallow copy of this [EntryView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EntryView copyWith({
    int? id,
    _ipaifbkf.Plan? plan,
    int? agreed,
    int? need,
    bool? iAgreed,
    bool? sent,
    int? votes,
    bool? iVoted,
  }) {
    return EntryView(
      id: id ?? this.id,
      plan: plan ?? this.plan.copyWith(),
      agreed: agreed ?? this.agreed,
      need: need ?? this.need,
      iAgreed: iAgreed ?? this.iAgreed,
      sent: sent ?? this.sent,
      votes: votes ?? this.votes,
      iVoted: iVoted ?? this.iVoted,
    );
  }
}
