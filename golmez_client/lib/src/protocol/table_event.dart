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
import 'hall_view.dart' as _i9bdqnjf;
import 'hand.dart' as _io63mlyu;
import 'table_view.dart' as _isedp8ai;

abstract class TableEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TableEvent._({
    required this.seq,
    required this.serverMs,
    this.view,
    this.hall,
    this.hand,
    this.caption,
  });

  factory TableEvent({
    required int seq,
    required int serverMs,
    _isedp8ai.TableView? view,
    _i9bdqnjf.HallView? hall,
    _io63mlyu.Hand? hand,
    String? caption,
  }) = _TableEventImpl;

  factory TableEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TableEvent(
      seq: jsonSerialization['seq'] as int,
      serverMs: jsonSerialization['serverMs'] as int,
      view: jsonSerialization['view'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_isedp8ai.TableView>(
              jsonSerialization['view'],
            ),
      hall: jsonSerialization['hall'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_i9bdqnjf.HallView>(
              jsonSerialization['hall'],
            ),
      hand: jsonSerialization['hand'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_io63mlyu.Hand>(
              jsonSerialization['hand'],
            ),
      caption: jsonSerialization['caption'] as String?,
    );
  }

  int seq;

  int serverMs;

  _isedp8ai.TableView? view;

  _i9bdqnjf.HallView? hall;

  _io63mlyu.Hand? hand;

  String? caption;

  /// Returns a shallow copy of this [TableEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TableEvent copyWith({
    int? seq,
    int? serverMs,
    _isedp8ai.TableView? view = const _UndefinedTableEvent$view(),
    _i9bdqnjf.HallView? hall = const _UndefinedTableEvent$hall(),
    _io63mlyu.Hand? hand = const _UndefinedTableEvent$hand(),
    String? caption,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TableEvent',
      'seq': seq,
      'serverMs': serverMs,
      if (view != null) 'view': view?.toJson(),
      if (hall != null) 'hall': hall?.toJson(),
      if (hand != null) 'hand': hand?.toJson(),
      if (caption != null) 'caption': caption,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TableEvent',
      'seq': seq,
      'serverMs': serverMs,
      if (view != null) 'view': view?.toJsonForProtocol(),
      if (hall != null) 'hall': hall?.toJsonForProtocol(),
      if (hand != null) 'hand': hand?.toJsonForProtocol(),
      if (caption != null) 'caption': caption,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTableEvent$view extends _isc.UndefinedSentinel
    implements _isedp8ai.TableView {
  const _UndefinedTableEvent$view();
}

class _UndefinedTableEvent$hall extends _isc.UndefinedSentinel
    implements _i9bdqnjf.HallView {
  const _UndefinedTableEvent$hall();
}

class _UndefinedTableEvent$hand extends _isc.UndefinedSentinel
    implements _io63mlyu.Hand {
  const _UndefinedTableEvent$hand();
}

class _TableEventImpl extends TableEvent {
  _TableEventImpl({
    required int seq,
    required int serverMs,
    _isedp8ai.TableView? view,
    _i9bdqnjf.HallView? hall,
    _io63mlyu.Hand? hand,
    String? caption,
  }) : super._(
         seq: seq,
         serverMs: serverMs,
         view: view,
         hall: hall,
         hand: hand,
         caption: caption,
       );

  /// Returns a shallow copy of this [TableEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TableEvent copyWith({
    int? seq,
    int? serverMs,
    _isedp8ai.TableView? view = const _UndefinedTableEvent$view(),
    _i9bdqnjf.HallView? hall = const _UndefinedTableEvent$hall(),
    _io63mlyu.Hand? hand = const _UndefinedTableEvent$hand(),
    Object? caption = _Undefined,
  }) {
    return TableEvent(
      seq: seq ?? this.seq,
      serverMs: serverMs ?? this.serverMs,
      view: view is _isc.UndefinedSentinel ? this.view?.copyWith() : view,
      hall: hall is _isc.UndefinedSentinel ? this.hall?.copyWith() : hall,
      hand: hand is _isc.UndefinedSentinel ? this.hand?.copyWith() : hand,
      caption: caption is String? ? caption : this.caption,
    );
  }
}
