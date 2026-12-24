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

enum Phase implements _isc.SerializableModel {
  lobby,
  topic,
  think,
  talk,
  pick,
  shape,
  make,
  seal,
  judging,
  ownPour,
  result,
  closed;

  static Phase fromJson(String name) {
    switch (name) {
      case 'lobby':
        return Phase.lobby;
      case 'topic':
        return Phase.topic;
      case 'think':
        return Phase.think;
      case 'talk':
        return Phase.talk;
      case 'pick':
        return Phase.pick;
      case 'shape':
        return Phase.shape;
      case 'make':
        return Phase.make;
      case 'seal':
        return Phase.seal;
      case 'judging':
        return Phase.judging;
      case 'ownPour':
        return Phase.ownPour;
      case 'result':
        return Phase.result;
      case 'closed':
        return Phase.closed;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "Phase"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
