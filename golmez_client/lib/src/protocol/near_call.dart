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
import 'near_person.dart' as _ih56f6nt;

abstract class NearCall
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearCall._({
    required this.id,
    required this.from,
    this.code,
  });

  factory NearCall({
    required int id,
    required _ih56f6nt.NearPerson from,
    String? code,
  }) = _NearCallImpl;

  factory NearCall.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearCall(
      id: jsonSerialization['id'] as int,
      from: _i3xxop22.Protocol().deserialize<_ih56f6nt.NearPerson>(
        jsonSerialization['from'],
      ),
      code: jsonSerialization['code'] as String?,
    );
  }

  /// Somebody on the same Wi-Fi waves, or calls us to their table.
  int id;

  _ih56f6nt.NearPerson from;

  /// Null is only a wave.
  String? code;

  /// Returns a shallow copy of this [NearCall]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearCall copyWith({
    int? id,
    _ih56f6nt.NearPerson? from,
    String? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearCall',
      'id': id,
      'from': from.toJson(),
      if (code != null) 'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearCall',
      'id': id,
      'from': from.toJsonForProtocol(),
      if (code != null) 'code': code,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NearCallImpl extends NearCall {
  _NearCallImpl({
    required int id,
    required _ih56f6nt.NearPerson from,
    String? code,
  }) : super._(
         id: id,
         from: from,
         code: code,
       );

  /// Returns a shallow copy of this [NearCall]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearCall copyWith({
    int? id,
    _ih56f6nt.NearPerson? from,
    Object? code = _Undefined,
  }) {
    return NearCall(
      id: id ?? this.id,
      from: from ?? this.from.copyWith(),
      code: code is String? ? code : this.code,
    );
  }
}
