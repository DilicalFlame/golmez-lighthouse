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

abstract class Remark
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Remark._({
    required this.box,
    required this.why,
  });

  factory Remark({
    required int box,
    required String why,
  }) = _RemarkImpl;

  factory Remark.fromJson(Map<String, dynamic> jsonSerialization) {
    return Remark(
      box: jsonSerialization['box'] as int,
      why: jsonSerialization['why'] as String,
    );
  }

  int box;

  String why;

  /// Returns a shallow copy of this [Remark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Remark copyWith({
    int? box,
    String? why,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Remark',
      'box': box,
      'why': why,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Remark',
      'box': box,
      'why': why,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RemarkImpl extends Remark {
  _RemarkImpl({
    required int box,
    required String why,
  }) : super._(
         box: box,
         why: why,
       );

  /// Returns a shallow copy of this [Remark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Remark copyWith({
    int? box,
    String? why,
  }) {
    return Remark(
      box: box ?? this.box,
      why: why ?? this.why,
    );
  }
}
