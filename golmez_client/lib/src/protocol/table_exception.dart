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

/// Every refusal a phone can receive. `code` is one of the codes in the Endpoints chapter.
abstract class TableException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  TableException._({
    required this.code,
    required this.message,
    this.suggestions,
  });

  factory TableException({
    required String code,
    required String message,
    List<String>? suggestions,
  }) = _TableExceptionImpl;

  factory TableException.fromJson(Map<String, dynamic> jsonSerialization) {
    return TableException(
      code: jsonSerialization['code'] as String,
      message: jsonSerialization['message'] as String,
      suggestions: jsonSerialization['suggestions'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<List<String>>(
              jsonSerialization['suggestions'],
            ),
    );
  }

  String code;

  String message;

  List<String>? suggestions;

  /// Returns a shallow copy of this [TableException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TableException copyWith({
    String? code,
    String? message,
    List<String>? suggestions = const _isc.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TableException',
      'code': code,
      'message': message,
      if (suggestions != null) 'suggestions': suggestions?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TableException',
      'code': code,
      'message': message,
      if (suggestions != null) 'suggestions': suggestions?.toJson(),
    };
  }

  @override
  String toString() {
    return 'TableException(code: $code, message: $message, suggestions: $suggestions)';
  }
}

class _TableExceptionImpl extends TableException {
  _TableExceptionImpl({
    required String code,
    required String message,
    List<String>? suggestions,
  }) : super._(
         code: code,
         message: message,
         suggestions: suggestions,
       );

  /// Returns a shallow copy of this [TableException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TableException copyWith({
    String? code,
    String? message,
    List<String>? suggestions = const _isc.$UndefinedList<String>(),
  }) {
    return TableException(
      code: code ?? this.code,
      message: message ?? this.message,
      suggestions: suggestions is _isc.UndefinedSentinel
          ? this.suggestions?.map((e0) => e0).toList()
          : suggestions,
    );
  }
}
