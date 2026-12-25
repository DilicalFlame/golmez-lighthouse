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
import 'near_call.dart' as _ijn8fszo;
import 'near_person.dart' as _ih56f6nt;
import 'sitting_peek.dart' as _iw1yz5wm;

abstract class Near
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Near._({
    required this.people,
    required this.tables,
    this.call,
    this.door,
  });

  factory Near({
    required List<_ih56f6nt.NearPerson> people,
    required List<_iw1yz5wm.SittingPeek> tables,
    _ijn8fszo.NearCall? call,
    String? door,
  }) = _NearImpl;

  factory Near.fromJson(Map<String, dynamic> jsonSerialization) {
    return Near(
      people: _i3xxop22.Protocol().deserialize<List<_ih56f6nt.NearPerson>>(
        jsonSerialization['people'],
      ),
      tables: _i3xxop22.Protocol().deserialize<List<_iw1yz5wm.SittingPeek>>(
        jsonSerialization['tables'],
      ),
      call: jsonSerialization['call'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_ijn8fszo.NearCall>(
              jsonSerialization['call'],
            ),
      door: jsonSerialization['door'] as String?,
    );
  }

  /// Everyone who has the app open on the same Wi-Fi and sits nowhere yet.
  List<_ih56f6nt.NearPerson> people;

  /// Their tables that have not begun.
  List<_iw1yz5wm.SittingPeek> tables;

  _ijn8fszo.NearCall? call;

  /// This computer on the Wi-Fi, while the app is being built.
  String? door;

  /// Returns a shallow copy of this [Near]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Near copyWith({
    List<_ih56f6nt.NearPerson>? people,
    List<_iw1yz5wm.SittingPeek>? tables,
    _ijn8fszo.NearCall? call = const _UndefinedNear$call(),
    String? door,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Near',
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'tables': tables.toJson(valueToJson: (v) => v.toJson()),
      if (call != null) 'call': call?.toJson(),
      if (door != null) 'door': door,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Near',
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tables': tables.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (call != null) 'call': call?.toJsonForProtocol(),
      if (door != null) 'door': door,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedNear$call extends _isc.UndefinedSentinel
    implements _ijn8fszo.NearCall {
  const _UndefinedNear$call();
}

class _NearImpl extends Near {
  _NearImpl({
    required List<_ih56f6nt.NearPerson> people,
    required List<_iw1yz5wm.SittingPeek> tables,
    _ijn8fszo.NearCall? call,
    String? door,
  }) : super._(
         people: people,
         tables: tables,
         call: call,
         door: door,
       );

  /// Returns a shallow copy of this [Near]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Near copyWith({
    List<_ih56f6nt.NearPerson>? people,
    List<_iw1yz5wm.SittingPeek>? tables,
    _ijn8fszo.NearCall? call = const _UndefinedNear$call(),
    Object? door = _Undefined,
  }) {
    return Near(
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      tables: tables ?? this.tables.map((e0) => e0.copyWith()).toList(),
      call: call is _isc.UndefinedSentinel ? this.call?.copyWith() : call,
      door: door is String? ? door : this.door,
    );
  }
}
