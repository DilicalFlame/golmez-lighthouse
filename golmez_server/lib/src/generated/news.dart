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
import 'remake.dart' as _id1gf86w;
import 'sitting_peek.dart' as _iw1yz5wm;

abstract class News
    implements _is.SerializableModel, _is.ProtocolSerialization {
  News._({
    required this.tables,
    required this.remakes,
  });

  factory News({
    required List<_iw1yz5wm.SittingPeek> tables,
    required List<_id1gf86w.Remake> remakes,
  }) = _NewsImpl;

  factory News.fromJson(Map<String, dynamic> jsonSerialization) {
    return News(
      tables: _iz5htk8q.Protocol().deserialize<List<_iw1yz5wm.SittingPeek>>(
        jsonSerialization['tables'],
      ),
      remakes: _iz5htk8q.Protocol().deserialize<List<_id1gf86w.Remake>>(
        jsonSerialization['remakes'],
      ),
    );
  }

  /// Tables that called one of my circles and are open now.
  List<_iw1yz5wm.SittingPeek> tables;

  List<_id1gf86w.Remake> remakes;

  /// Returns a shallow copy of this [News]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  News copyWith({
    List<_iw1yz5wm.SittingPeek>? tables,
    List<_id1gf86w.Remake>? remakes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'News',
      'tables': tables.toJson(valueToJson: (v) => v.toJson()),
      'remakes': remakes.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'News',
      'tables': tables.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'remakes': remakes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _NewsImpl extends News {
  _NewsImpl({
    required List<_iw1yz5wm.SittingPeek> tables,
    required List<_id1gf86w.Remake> remakes,
  }) : super._(
         tables: tables,
         remakes: remakes,
       );

  /// Returns a shallow copy of this [News]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  News copyWith({
    List<_iw1yz5wm.SittingPeek>? tables,
    List<_id1gf86w.Remake>? remakes,
  }) {
    return News(
      tables: tables ?? this.tables.map((e0) => e0.copyWith()).toList(),
      remakes: remakes ?? this.remakes.map((e0) => e0.copyWith()).toList(),
    );
  }
}
