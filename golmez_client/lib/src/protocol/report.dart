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

abstract class Report
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Report._({
    this.id,
    required this.sittingId,
    required this.reporterId,
    this.targetId,
    required this.reason,
    this.note,
    this.excerpt,
    String? state,
    this.closeBy,
    DateTime? createdAt,
  }) : state = state ?? 'open',
       createdAt = createdAt ?? DateTime.now();

  factory Report({
    int? id,
    required int sittingId,
    required int reporterId,
    int? targetId,
    required String reason,
    String? note,
    String? excerpt,
    String? state,
    int? closeBy,
    DateTime? createdAt,
  }) = _ReportImpl;

  factory Report.fromJson(Map<String, dynamic> jsonSerialization) {
    return Report(
      id: jsonSerialization['id'] as int?,
      sittingId: jsonSerialization['sittingId'] as int,
      reporterId: jsonSerialization['reporterId'] as int,
      targetId: jsonSerialization['targetId'] as int?,
      reason: jsonSerialization['reason'] as String,
      note: jsonSerialization['note'] as String?,
      excerpt: jsonSerialization['excerpt'] as String?,
      state: jsonSerialization['state'] as String?,
      closeBy: jsonSerialization['closeBy'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sittingId;

  int reporterId;

  int? targetId;

  String reason;

  String? note;

  String? excerpt;

  String state;

  int? closeBy;

  DateTime createdAt;

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Report copyWith({
    int? id,
    int? sittingId,
    int? reporterId,
    int? targetId,
    String? reason,
    String? note,
    String? excerpt,
    String? state,
    int? closeBy,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Report',
      if (id != null) 'id': id,
      'sittingId': sittingId,
      'reporterId': reporterId,
      if (targetId != null) 'targetId': targetId,
      'reason': reason,
      if (note != null) 'note': note,
      if (excerpt != null) 'excerpt': excerpt,
      'state': state,
      if (closeBy != null) 'closeBy': closeBy,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Report',
      if (id != null) 'id': id,
      'sittingId': sittingId,
      'reporterId': reporterId,
      if (targetId != null) 'targetId': targetId,
      'reason': reason,
      if (note != null) 'note': note,
      if (excerpt != null) 'excerpt': excerpt,
      'state': state,
      if (closeBy != null) 'closeBy': closeBy,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportImpl extends Report {
  _ReportImpl({
    int? id,
    required int sittingId,
    required int reporterId,
    int? targetId,
    required String reason,
    String? note,
    String? excerpt,
    String? state,
    int? closeBy,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sittingId: sittingId,
         reporterId: reporterId,
         targetId: targetId,
         reason: reason,
         note: note,
         excerpt: excerpt,
         state: state,
         closeBy: closeBy,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Report copyWith({
    Object? id = _Undefined,
    int? sittingId,
    int? reporterId,
    Object? targetId = _Undefined,
    String? reason,
    Object? note = _Undefined,
    Object? excerpt = _Undefined,
    String? state,
    Object? closeBy = _Undefined,
    DateTime? createdAt,
  }) {
    return Report(
      id: id is int? ? id : this.id,
      sittingId: sittingId ?? this.sittingId,
      reporterId: reporterId ?? this.reporterId,
      targetId: targetId is int? ? targetId : this.targetId,
      reason: reason ?? this.reason,
      note: note is String? ? note : this.note,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
      state: state ?? this.state,
      closeBy: closeBy is int? ? closeBy : this.closeBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
