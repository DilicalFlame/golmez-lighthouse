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
import 'usage_day.dart' as _i0je6fpj;

abstract class CostView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CostView._({
    required this.days,
    required this.sittings,
    required this.speech,
    required this.owl,
    required this.limit,
  });

  factory CostView({
    required List<_i0je6fpj.UsageDay> days,
    required int sittings,
    required int speech,
    required int owl,
    required int limit,
  }) = _CostViewImpl;

  factory CostView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CostView(
      days: _iz5htk8q.Protocol().deserialize<List<_i0je6fpj.UsageDay>>(
        jsonSerialization['days'],
      ),
      sittings: jsonSerialization['sittings'] as int,
      speech: jsonSerialization['speech'] as int,
      owl: jsonSerialization['owl'] as int,
      limit: jsonSerialization['limit'] as int,
    );
  }

  /// Money is in paise.
  List<_i0je6fpj.UsageDay> days;

  int sittings;

  int speech;

  int owl;

  int limit;

  /// Returns a shallow copy of this [CostView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CostView copyWith({
    List<_i0je6fpj.UsageDay>? days,
    int? sittings,
    int? speech,
    int? owl,
    int? limit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CostView',
      'days': days.toJson(valueToJson: (v) => v.toJson()),
      'sittings': sittings,
      'speech': speech,
      'owl': owl,
      'limit': limit,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CostView',
      'days': days.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sittings': sittings,
      'speech': speech,
      'owl': owl,
      'limit': limit,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CostViewImpl extends CostView {
  _CostViewImpl({
    required List<_i0je6fpj.UsageDay> days,
    required int sittings,
    required int speech,
    required int owl,
    required int limit,
  }) : super._(
         days: days,
         sittings: sittings,
         speech: speech,
         owl: owl,
         limit: limit,
       );

  /// Returns a shallow copy of this [CostView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CostView copyWith({
    List<_i0je6fpj.UsageDay>? days,
    int? sittings,
    int? speech,
    int? owl,
    int? limit,
  }) {
    return CostView(
      days: days ?? this.days.map((e0) => e0.copyWith()).toList(),
      sittings: sittings ?? this.sittings,
      speech: speech ?? this.speech,
      owl: owl ?? this.owl,
      limit: limit ?? this.limit,
    );
  }
}
