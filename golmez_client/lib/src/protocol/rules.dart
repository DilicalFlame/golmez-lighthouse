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
import 'pace.dart' as _i26a4ops;
import 'table_kind.dart' as _ivjrsd6a;

abstract class Rules
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Rules._({
    _i26a4ops.Pace? pace,
    int? turnSeconds,
    bool? allowTyped,
    bool? tota,
    _ivjrsd6a.TableKind? kind,
    bool? open,
    bool? hosted,
  }) : pace = pace ?? _i26a4ops.Pace.quick,
       turnSeconds = turnSeconds ?? 20,
       allowTyped = allowTyped ?? true,
       tota = tota ?? false,
       kind = kind ?? _ivjrsd6a.TableKind.round,
       open = open ?? false,
       hosted = hosted ?? false;

  factory Rules({
    _i26a4ops.Pace? pace,
    int? turnSeconds,
    bool? allowTyped,
    bool? tota,
    _ivjrsd6a.TableKind? kind,
    bool? open,
    bool? hosted,
  }) = _RulesImpl;

  factory Rules.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rules(
      pace: jsonSerialization['pace'] == null
          ? null
          : _i26a4ops.Pace.fromJson((jsonSerialization['pace'] as String)),
      turnSeconds: jsonSerialization['turnSeconds'] as int?,
      allowTyped: jsonSerialization['allowTyped'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['allowTyped']),
      tota: jsonSerialization['tota'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['tota']),
      kind: jsonSerialization['kind'] == null
          ? null
          : _ivjrsd6a.TableKind.fromJson((jsonSerialization['kind'] as String)),
      open: jsonSerialization['open'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['open']),
      hosted: jsonSerialization['hosted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['hosted']),
    );
  }

  _i26a4ops.Pace pace;

  int turnSeconds;

  bool allowTyped;

  bool tota;

  _ivjrsd6a.TableKind kind;

  bool open;

  bool hosted;

  /// Returns a shallow copy of this [Rules]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Rules copyWith({
    _i26a4ops.Pace? pace,
    int? turnSeconds,
    bool? allowTyped,
    bool? tota,
    _ivjrsd6a.TableKind? kind,
    bool? open,
    bool? hosted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rules',
      'pace': pace.toJson(),
      'turnSeconds': turnSeconds,
      'allowTyped': allowTyped,
      'tota': tota,
      'kind': kind.toJson(),
      'open': open,
      'hosted': hosted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rules',
      'pace': pace.toJson(),
      'turnSeconds': turnSeconds,
      'allowTyped': allowTyped,
      'tota': tota,
      'kind': kind.toJson(),
      'open': open,
      'hosted': hosted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RulesImpl extends Rules {
  _RulesImpl({
    _i26a4ops.Pace? pace,
    int? turnSeconds,
    bool? allowTyped,
    bool? tota,
    _ivjrsd6a.TableKind? kind,
    bool? open,
    bool? hosted,
  }) : super._(
         pace: pace,
         turnSeconds: turnSeconds,
         allowTyped: allowTyped,
         tota: tota,
         kind: kind,
         open: open,
         hosted: hosted,
       );

  /// Returns a shallow copy of this [Rules]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Rules copyWith({
    _i26a4ops.Pace? pace,
    int? turnSeconds,
    bool? allowTyped,
    bool? tota,
    _ivjrsd6a.TableKind? kind,
    bool? open,
    bool? hosted,
  }) {
    return Rules(
      pace: pace ?? this.pace,
      turnSeconds: turnSeconds ?? this.turnSeconds,
      allowTyped: allowTyped ?? this.allowTyped,
      tota: tota ?? this.tota,
      kind: kind ?? this.kind,
      open: open ?? this.open,
      hosted: hosted ?? this.hosted,
    );
  }
}
