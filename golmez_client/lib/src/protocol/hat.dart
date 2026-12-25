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

abstract class Hat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Hat._({
    required this.who,
    required this.wish,
  });

  factory Hat({
    required String who,
    required String wish,
  }) = _HatImpl;

  factory Hat.fromJson(Map<String, dynamic> jsonSerialization) {
    return Hat(
      who: jsonSerialization['who'] as String,
      wish: jsonSerialization['wish'] as String,
    );
  }

  /// Who somebody plays at a Hat Table, and what that one secretly wants.
  String who;

  String wish;

  /// Returns a shallow copy of this [Hat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Hat copyWith({
    String? who,
    String? wish,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Hat',
      'who': who,
      'wish': wish,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Hat',
      'who': who,
      'wish': wish,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HatImpl extends Hat {
  _HatImpl({
    required String who,
    required String wish,
  }) : super._(
         who: who,
         wish: wish,
       );

  /// Returns a shallow copy of this [Hat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Hat copyWith({
    String? who,
    String? wish,
  }) {
    return Hat(
      who: who ?? this.who,
      wish: wish ?? this.wish,
    );
  }
}
