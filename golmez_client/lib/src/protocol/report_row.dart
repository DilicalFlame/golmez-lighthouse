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

abstract class ReportRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportRow._({
    required this.id,
    required this.sittingId,
    required this.reason,
    this.note,
    this.excerpt,
    required this.about,
    required this.harm,
    required this.at,
    required this.closing,
  });

  factory ReportRow({
    required int id,
    required int sittingId,
    required String reason,
    String? note,
    String? excerpt,
    required bool about,
    required int harm,
    required DateTime at,
    required bool closing,
  }) = _ReportRowImpl;

  factory ReportRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportRow(
      id: jsonSerialization['id'] as int,
      sittingId: jsonSerialization['sittingId'] as int,
      reason: jsonSerialization['reason'] as String,
      note: jsonSerialization['note'] as String?,
      excerpt: jsonSerialization['excerpt'] as String?,
      about: _isc.BoolJsonExtension.fromJson(jsonSerialization['about']),
      harm: jsonSerialization['harm'] as int,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      closing: _isc.BoolJsonExtension.fromJson(jsonSerialization['closing']),
    );
  }

  /// Without names. Those need a reason.
  int id;

  int sittingId;

  String reason;

  String? note;

  String? excerpt;

  bool about;

  int harm;

  DateTime at;

  /// One keeper wants this account closed; it takes another.
  bool closing;

  /// Returns a shallow copy of this [ReportRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportRow copyWith({
    int? id,
    int? sittingId,
    String? reason,
    String? note,
    String? excerpt,
    bool? about,
    int? harm,
    DateTime? at,
    bool? closing,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportRow',
      'id': id,
      'sittingId': sittingId,
      'reason': reason,
      if (note != null) 'note': note,
      if (excerpt != null) 'excerpt': excerpt,
      'about': about,
      'harm': harm,
      'at': at.toJson(),
      'closing': closing,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportRow',
      'id': id,
      'sittingId': sittingId,
      'reason': reason,
      if (note != null) 'note': note,
      if (excerpt != null) 'excerpt': excerpt,
      'about': about,
      'harm': harm,
      'at': at.toJson(),
      'closing': closing,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportRowImpl extends ReportRow {
  _ReportRowImpl({
    required int id,
    required int sittingId,
    required String reason,
    String? note,
    String? excerpt,
    required bool about,
    required int harm,
    required DateTime at,
    required bool closing,
  }) : super._(
         id: id,
         sittingId: sittingId,
         reason: reason,
         note: note,
         excerpt: excerpt,
         about: about,
         harm: harm,
         at: at,
         closing: closing,
       );

  /// Returns a shallow copy of this [ReportRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportRow copyWith({
    int? id,
    int? sittingId,
    String? reason,
    Object? note = _Undefined,
    Object? excerpt = _Undefined,
    bool? about,
    int? harm,
    DateTime? at,
    bool? closing,
  }) {
    return ReportRow(
      id: id ?? this.id,
      sittingId: sittingId ?? this.sittingId,
      reason: reason ?? this.reason,
      note: note is String? ? note : this.note,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
      about: about ?? this.about,
      harm: harm ?? this.harm,
      at: at ?? this.at,
      closing: closing ?? this.closing,
    );
  }
}
