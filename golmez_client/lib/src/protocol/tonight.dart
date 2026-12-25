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

abstract class Tonight
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Tonight._({
    required this.tables,
    required this.people,
    required this.plans,
    required this.usual,
    this.owlMillis,
    required this.spent,
    required this.limit,
    required this.hours,
    required this.reports,
    this.oldestReport,
    required this.topicsWaiting,
    required this.plansWaiting,
  });

  factory Tonight({
    required int tables,
    required int people,
    required int plans,
    required int usual,
    int? owlMillis,
    required int spent,
    required int limit,
    required List<int> hours,
    required int reports,
    DateTime? oldestReport,
    required int topicsWaiting,
    required int plansWaiting,
  }) = _TonightImpl;

  factory Tonight.fromJson(Map<String, dynamic> jsonSerialization) {
    return Tonight(
      tables: jsonSerialization['tables'] as int,
      people: jsonSerialization['people'] as int,
      plans: jsonSerialization['plans'] as int,
      usual: jsonSerialization['usual'] as int,
      owlMillis: jsonSerialization['owlMillis'] as int?,
      spent: jsonSerialization['spent'] as int,
      limit: jsonSerialization['limit'] as int,
      hours: _i3xxop22.Protocol().deserialize<List<int>>(
        jsonSerialization['hours'],
      ),
      reports: jsonSerialization['reports'] as int,
      oldestReport: jsonSerialization['oldestReport'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['oldestReport'],
            ),
      topicsWaiting: jsonSerialization['topicsWaiting'] as int,
      plansWaiting: jsonSerialization['plansWaiting'] as int,
    );
  }

  int tables;

  int people;

  int plans;

  int usual;

  int? owlMillis;

  int spent;

  int limit;

  /// Sittings begun in each hour of today.
  List<int> hours;

  int reports;

  DateTime? oldestReport;

  int topicsWaiting;

  int plansWaiting;

  /// Returns a shallow copy of this [Tonight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Tonight copyWith({
    int? tables,
    int? people,
    int? plans,
    int? usual,
    int? owlMillis,
    int? spent,
    int? limit,
    List<int>? hours,
    int? reports,
    DateTime? oldestReport = const _isc.$UndefinedDateTime(),
    int? topicsWaiting,
    int? plansWaiting,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Tonight',
      'tables': tables,
      'people': people,
      'plans': plans,
      'usual': usual,
      if (owlMillis != null) 'owlMillis': owlMillis,
      'spent': spent,
      'limit': limit,
      'hours': hours.toJson(),
      'reports': reports,
      if (oldestReport != null) 'oldestReport': oldestReport?.toJson(),
      'topicsWaiting': topicsWaiting,
      'plansWaiting': plansWaiting,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Tonight',
      'tables': tables,
      'people': people,
      'plans': plans,
      'usual': usual,
      if (owlMillis != null) 'owlMillis': owlMillis,
      'spent': spent,
      'limit': limit,
      'hours': hours.toJson(),
      'reports': reports,
      if (oldestReport != null) 'oldestReport': oldestReport?.toJson(),
      'topicsWaiting': topicsWaiting,
      'plansWaiting': plansWaiting,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TonightImpl extends Tonight {
  _TonightImpl({
    required int tables,
    required int people,
    required int plans,
    required int usual,
    int? owlMillis,
    required int spent,
    required int limit,
    required List<int> hours,
    required int reports,
    DateTime? oldestReport,
    required int topicsWaiting,
    required int plansWaiting,
  }) : super._(
         tables: tables,
         people: people,
         plans: plans,
         usual: usual,
         owlMillis: owlMillis,
         spent: spent,
         limit: limit,
         hours: hours,
         reports: reports,
         oldestReport: oldestReport,
         topicsWaiting: topicsWaiting,
         plansWaiting: plansWaiting,
       );

  /// Returns a shallow copy of this [Tonight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Tonight copyWith({
    int? tables,
    int? people,
    int? plans,
    int? usual,
    Object? owlMillis = _Undefined,
    int? spent,
    int? limit,
    List<int>? hours,
    int? reports,
    DateTime? oldestReport = const _isc.$UndefinedDateTime(),
    int? topicsWaiting,
    int? plansWaiting,
  }) {
    return Tonight(
      tables: tables ?? this.tables,
      people: people ?? this.people,
      plans: plans ?? this.plans,
      usual: usual ?? this.usual,
      owlMillis: owlMillis is int? ? owlMillis : this.owlMillis,
      spent: spent ?? this.spent,
      limit: limit ?? this.limit,
      hours: hours ?? this.hours.map((e0) => e0).toList(),
      reports: reports ?? this.reports,
      oldestReport: oldestReport is _isc.UndefinedSentinel
          ? this.oldestReport
          : oldestReport,
      topicsWaiting: topicsWaiting ?? this.topicsWaiting,
      plansWaiting: plansWaiting ?? this.plansWaiting,
    );
  }
}
