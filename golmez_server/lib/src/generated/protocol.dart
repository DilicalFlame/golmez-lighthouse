/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:golmez_server/src/generated/circle_view.dart' as _i2nxppid;
import 'package:golmez_server/src/generated/hall_event.dart' as _izek7l0x;
import 'package:golmez_server/src/generated/plan.dart' as _ilczmhzk;
import 'package:golmez_server/src/generated/topic_card.dart' as _iaghs2kl;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'chit_kind.dart' as _ikut2djy;
import 'chit_view.dart' as _ijitp6s4;
import 'circle.dart' as _in9kea01;
import 'circle_member.dart' as _it0k1ed7;
import 'circle_seat.dart' as _iho08cn5;
import 'circle_view.dart' as _i8l120dv;
import 'debate.dart' as _imp9ie0f;
import 'fix.dart' as _i209fny4;
import 'hall.dart' as _if12p0rl;
import 'hall_event.dart' as _iiwufhvk;
import 'hall_peek.dart' as _ii1jwgr2;
import 'hall_report.dart' as _i0fq1uk1;
import 'hall_seat.dart' as _ima82y7p;
import 'hall_stage.dart' as _iu59noo7;
import 'hall_view.dart' as _i9bdqnjf;
import 'hand.dart' as _io63mlyu;
import 'hat.dart' as _i5psaetr;
import 'hold.dart' as _i0moiy08;
import 'line_entry.dart' as _iniifodp;
import 'news.dart' as _i68012sm;
import 'note_item.dart' as _ic7l2zly;
import 'pace.dart' as _i26a4ops;
import 'pair_code.dart' as _iswu7b1g;
import 'phase.dart' as _i5289tap;
import 'piece_kind.dart' as _ig8b4d4j;
import 'plan.dart' as _ipaifbkf;
import 'plan_member.dart' as _in1itxr2;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;
import 'player.dart' as _imuqra0a;
import 'points_view.dart' as _itwnp3r6;
import 'pour_entry.dart' as _i7ryelxy;
import 'remake.dart' as _id1gf86w;
import 'remark.dart' as _in40g5uj;
import 'report.dart' as _i2t8i3ij;
import 'rules.dart' as _icf1w22n;
import 'seat_state.dart' as _it43ngsy;
import 'seat_view.dart' as _i0nmdhhy;
import 'sitting.dart' as _ib7m7yf8;
import 'sitting_peek.dart' as _iw1yz5wm;
import 'table_event.dart' as _ir7zqxi4;
import 'table_exception.dart' as _itoy2b8q;
import 'table_kind.dart' as _ivjrsd6a;
import 'table_state.dart' as _ixq0ncp7;
import 'table_view.dart' as _isedp8ai;
import 'talk_step.dart' as _imigrc6b;
import 'topic_card.dart' as _ix72jbte;
import 'topic_size.dart' as _iktbengr;
import 'turn.dart' as _i0nsa51h;
import 'verdict.dart' as _iau63l5f;
export 'chit_kind.dart';
export 'chit_view.dart';
export 'circle.dart';
export 'circle_member.dart';
export 'circle_seat.dart';
export 'circle_view.dart';
export 'debate.dart';
export 'fix.dart';
export 'hall.dart';
export 'hall_event.dart';
export 'hall_peek.dart';
export 'hall_report.dart';
export 'hall_seat.dart';
export 'hall_stage.dart';
export 'hall_view.dart';
export 'hand.dart';
export 'hat.dart';
export 'hold.dart';
export 'line_entry.dart';
export 'news.dart';
export 'note_item.dart';
export 'pace.dart';
export 'pair_code.dart';
export 'phase.dart';
export 'piece_kind.dart';
export 'plan.dart';
export 'plan_member.dart';
export 'plan_piece.dart';
export 'plan_shape.dart';
export 'player.dart';
export 'points_view.dart';
export 'pour_entry.dart';
export 'remake.dart';
export 'remark.dart';
export 'report.dart';
export 'rules.dart';
export 'seat_state.dart';
export 'seat_view.dart';
export 'sitting.dart';
export 'sitting_peek.dart';
export 'table_event.dart';
export 'table_exception.dart';
export 'table_kind.dart';
export 'table_state.dart';
export 'table_view.dart';
export 'talk_step.dart';
export 'topic_card.dart';
export 'topic_size.dart';
export 'turn.dart';
export 'verdict.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ikut2djy.ChitKind>,
          _is.getType<_ijitp6s4.ChitView>,
          _is.getType<_in9kea01.Circle>,
          _is.getType<_it0k1ed7.CircleMember>,
          _is.getType<_iho08cn5.CircleSeat>,
          _is.getType<_i8l120dv.CircleView>,
          _is.getType<_imp9ie0f.Debate>,
          _is.getType<_i209fny4.Fix>,
          _is.getType<_if12p0rl.Hall>,
          _is.getType<_iiwufhvk.HallEvent>,
          _is.getType<_ii1jwgr2.HallPeek>,
          _is.getType<_i0fq1uk1.HallReport>,
          _is.getType<_ima82y7p.HallSeat>,
          _is.getType<_iu59noo7.HallStage>,
          _is.getType<_i9bdqnjf.HallView>,
          _is.getType<_io63mlyu.Hand>,
          _is.getType<_i5psaetr.Hat>,
          _is.getType<_i0moiy08.Hold>,
          _is.getType<_iniifodp.LineEntry>,
          _is.getType<_i68012sm.News>,
          _is.getType<_ic7l2zly.NoteItem>,
          _is.getType<_i26a4ops.Pace>,
          _is.getType<_iswu7b1g.PairCode>,
          _is.getType<_i5289tap.Phase>,
          _is.getType<_ig8b4d4j.PieceKind>,
          _is.getType<_ipaifbkf.Plan>,
          _is.getType<_in1itxr2.PlanMember>,
          _is.getType<_is1x1ljm.PlanPiece>,
          _is.getType<_isaxhi7j.PlanShape>,
          _is.getType<_imuqra0a.Player>,
          _is.getType<_itwnp3r6.PointsView>,
          _is.getType<_i7ryelxy.PourEntry>,
          _is.getType<_id1gf86w.Remake>,
          _is.getType<_in40g5uj.Remark>,
          _is.getType<_i2t8i3ij.Report>,
          _is.getType<_icf1w22n.Rules>,
          _is.getType<_it43ngsy.SeatState>,
          _is.getType<_i0nmdhhy.SeatView>,
          _is.getType<_ib7m7yf8.Sitting>,
          _is.getType<_iw1yz5wm.SittingPeek>,
          _is.getType<_ir7zqxi4.TableEvent>,
          _is.getType<_itoy2b8q.TableException>,
          _is.getType<_ivjrsd6a.TableKind>,
          _is.getType<_ixq0ncp7.TableState>,
          _is.getType<_isedp8ai.TableView>,
          _is.getType<_imigrc6b.TalkStep>,
          _is.getType<_ix72jbte.TopicCard>,
          _is.getType<_iktbengr.TopicSize>,
          _is.getType<_i0nsa51h.Turn>,
          _is.getType<_iau63l5f.Verdict>,
          _is.getType<_ikut2djy.ChitKind?>,
          _is.getType<_ijitp6s4.ChitView?>,
          _is.getType<_in9kea01.Circle?>,
          _is.getType<_it0k1ed7.CircleMember?>,
          _is.getType<_iho08cn5.CircleSeat?>,
          _is.getType<_i8l120dv.CircleView?>,
          _is.getType<_imp9ie0f.Debate?>,
          _is.getType<_i209fny4.Fix?>,
          _is.getType<_if12p0rl.Hall?>,
          _is.getType<_iiwufhvk.HallEvent?>,
          _is.getType<_ii1jwgr2.HallPeek?>,
          _is.getType<_i0fq1uk1.HallReport?>,
          _is.getType<_ima82y7p.HallSeat?>,
          _is.getType<_iu59noo7.HallStage?>,
          _is.getType<_i9bdqnjf.HallView?>,
          _is.getType<_io63mlyu.Hand?>,
          _is.getType<_i5psaetr.Hat?>,
          _is.getType<_i0moiy08.Hold?>,
          _is.getType<_iniifodp.LineEntry?>,
          _is.getType<_i68012sm.News?>,
          _is.getType<_ic7l2zly.NoteItem?>,
          _is.getType<_i26a4ops.Pace?>,
          _is.getType<_iswu7b1g.PairCode?>,
          _is.getType<_i5289tap.Phase?>,
          _is.getType<_ig8b4d4j.PieceKind?>,
          _is.getType<_ipaifbkf.Plan?>,
          _is.getType<_in1itxr2.PlanMember?>,
          _is.getType<_is1x1ljm.PlanPiece?>,
          _is.getType<_isaxhi7j.PlanShape?>,
          _is.getType<_imuqra0a.Player?>,
          _is.getType<_itwnp3r6.PointsView?>,
          _is.getType<_i7ryelxy.PourEntry?>,
          _is.getType<_id1gf86w.Remake?>,
          _is.getType<_in40g5uj.Remark?>,
          _is.getType<_i2t8i3ij.Report?>,
          _is.getType<_icf1w22n.Rules?>,
          _is.getType<_it43ngsy.SeatState?>,
          _is.getType<_i0nmdhhy.SeatView?>,
          _is.getType<_ib7m7yf8.Sitting?>,
          _is.getType<_iw1yz5wm.SittingPeek?>,
          _is.getType<_ir7zqxi4.TableEvent?>,
          _is.getType<_itoy2b8q.TableException?>,
          _is.getType<_ivjrsd6a.TableKind?>,
          _is.getType<_ixq0ncp7.TableState?>,
          _is.getType<_isedp8ai.TableView?>,
          _is.getType<_imigrc6b.TalkStep?>,
          _is.getType<_ix72jbte.TopicCard?>,
          _is.getType<_iktbengr.TopicSize?>,
          _is.getType<_i0nsa51h.Turn?>,
          _is.getType<_iau63l5f.Verdict?>,
          _is.getType<List<_iho08cn5.CircleSeat>>,
          _is.getType<List<_ipaifbkf.Plan>>,
          _is.getType<List<String>>,
          _is.getType<List<_is1x1ljm.PlanPiece>>,
          _is.getType<List<_ima82y7p.HallSeat>>,
          _is.getType<List<int>>,
          _is.getType<Map<String, int>>,
          _is.getType<List<int?>>,
          _is.getType<List<_ii1jwgr2.HallPeek>>,
          _is.getType<List<_iw1yz5wm.SittingPeek>>,
          _is.getType<List<_id1gf86w.Remake>>,
          _is.getType<List<_ijitp6s4.ChitView>>,
          _is.getType<List<_i0nmdhhy.SeatView>>,
          _is.getType<List<_itwnp3r6.PointsView>>,
          _is.getType<List<int>?>,
          _is.getType<List<double>>,
          _is.getType<List<double>?>,
          _is.getType<List<_ic7l2zly.NoteItem>>,
          _is.getType<List<String>?>,
          _is.getType<List<_it43ngsy.SeatState>>,
          _is.getType<List<_ix72jbte.TopicCard>>,
          _is.getType<List<_iniifodp.LineEntry>>,
          _is.getType<List<_i7ryelxy.PourEntry>>,
          _is.getType<List<_i0moiy08.Hold>>,
          _is.getType<List<_i2nxppid.CircleView>>,
          _is.getType<List<_izek7l0x.HallEvent>>,
          _is.getType<List<int>>,
          _is.getType<List<_ilczmhzk.Plan>>,
          _is.getType<List<_iaghs2kl.TopicCard>>,
          _is.getType<List<String>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'ChitKind',
          'ChitView',
          'Circle',
          'CircleMember',
          'CircleSeat',
          'CircleView',
          'Debate',
          'Fix',
          'Hall',
          'HallEvent',
          'HallPeek',
          'HallReport',
          'HallSeat',
          'HallStage',
          'HallView',
          'Hand',
          'Hat',
          'Hold',
          'LineEntry',
          'News',
          'NoteItem',
          'Pace',
          'PairCode',
          'Phase',
          'PieceKind',
          'Plan',
          'PlanMember',
          'PlanPiece',
          'PlanShape',
          'Player',
          'PointsView',
          'PourEntry',
          'Remake',
          'Remark',
          'Report',
          'Rules',
          'SeatState',
          'SeatView',
          'Sitting',
          'SittingPeek',
          'TableEvent',
          'TableException',
          'TableKind',
          'TableState',
          'TableView',
          'TalkStep',
          'TopicCard',
          'TopicSize',
          'Turn',
          'Verdict',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'circle',
      dartName: 'Circle',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'circle__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'circle_member',
      dartName: 'CircleMember',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'circleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'playerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'circle_member_fk_0',
          columns: ['circleId'],
          referenceTable: 'circle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'circle_member_fk_1',
          columns: ['playerId'],
          referenceTable: 'player',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'circle_member_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'circleId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'circle_member_player_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'hall',
      dartName: 'Hall',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'topic',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:TopicCard',
        ),
        _isp.ColumnDefinition(
          name: 'pace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Pace',
        ),
        _isp.ColumnDefinition(
          name: 'stage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:HallStage',
        ),
        _isp.ColumnDefinition(
          name: 'people',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:HallSeat>',
        ),
        _isp.ColumnDefinition(
          name: 'sittings',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<int>',
        ),
        _isp.ColumnDefinition(
          name: 'pours',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'Map<String,int>',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'startsAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'expected',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'closedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'hall_open_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'closedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'plan',
      dartName: 'Plan',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sittingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'topic',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'protocol:TopicCard',
        ),
        _isp.ColumnDefinition(
          name: 'shape',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PlanShape',
        ),
        _isp.ColumnDefinition(
          name: 'pieces',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:PlanPiece>',
        ),
        _isp.ColumnDefinition(
          name: 'chits',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:ChitView>',
        ),
        _isp.ColumnDefinition(
          name: 'people',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:SeatView>',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:PointsView>',
        ),
        _isp.ColumnDefinition(
          name: 'asText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sealed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'agreedByAll',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'verdict',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'protocol:Verdict?',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'stars',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'worked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'remakeOf',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'consents',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<int>?',
        ),
        _isp.ColumnDefinition(
          name: 'shown',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'hideNames',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'plan_fk_0',
          columns: ['sittingId'],
          referenceTable: 'sitting',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'plan_member',
      dartName: 'PlanMember',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'planId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'playerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'plan_member_fk_0',
          columns: ['planId'],
          referenceTable: 'plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'plan_member_fk_1',
          columns: ['playerId'],
          referenceTable: 'player',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'plan_member_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'planId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'plan_member_player_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'playerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'player',
      dartName: 'Player',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'person',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'adultDeclaredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'stars',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'player__authUserId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'report',
      dartName: 'Report',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sittingId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reporterId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'targetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'excerpt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'sitting',
      dartName: 'Sitting',
      schema: 'public',
      module: 'golmez',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'phase',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Phase',
        ),
        _isp.ColumnDefinition(
          name: 'snapshot',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'closedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sitting_open_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'closedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ikut2djy.ChitKind) {
      return _ikut2djy.ChitKind.fromJson(data) as T;
    }
    if (t == _ijitp6s4.ChitView) {
      return _ijitp6s4.ChitView.fromJson(data) as T;
    }
    if (t == _in9kea01.Circle) {
      return _in9kea01.Circle.fromJson(data) as T;
    }
    if (t == _it0k1ed7.CircleMember) {
      return _it0k1ed7.CircleMember.fromJson(data) as T;
    }
    if (t == _iho08cn5.CircleSeat) {
      return _iho08cn5.CircleSeat.fromJson(data) as T;
    }
    if (t == _i8l120dv.CircleView) {
      return _i8l120dv.CircleView.fromJson(data) as T;
    }
    if (t == _imp9ie0f.Debate) {
      return _imp9ie0f.Debate.fromJson(data) as T;
    }
    if (t == _i209fny4.Fix) {
      return _i209fny4.Fix.fromJson(data) as T;
    }
    if (t == _if12p0rl.Hall) {
      return _if12p0rl.Hall.fromJson(data) as T;
    }
    if (t == _iiwufhvk.HallEvent) {
      return _iiwufhvk.HallEvent.fromJson(data) as T;
    }
    if (t == _ii1jwgr2.HallPeek) {
      return _ii1jwgr2.HallPeek.fromJson(data) as T;
    }
    if (t == _i0fq1uk1.HallReport) {
      return _i0fq1uk1.HallReport.fromJson(data) as T;
    }
    if (t == _ima82y7p.HallSeat) {
      return _ima82y7p.HallSeat.fromJson(data) as T;
    }
    if (t == _iu59noo7.HallStage) {
      return _iu59noo7.HallStage.fromJson(data) as T;
    }
    if (t == _i9bdqnjf.HallView) {
      return _i9bdqnjf.HallView.fromJson(data) as T;
    }
    if (t == _io63mlyu.Hand) {
      return _io63mlyu.Hand.fromJson(data) as T;
    }
    if (t == _i5psaetr.Hat) {
      return _i5psaetr.Hat.fromJson(data) as T;
    }
    if (t == _i0moiy08.Hold) {
      return _i0moiy08.Hold.fromJson(data) as T;
    }
    if (t == _iniifodp.LineEntry) {
      return _iniifodp.LineEntry.fromJson(data) as T;
    }
    if (t == _i68012sm.News) {
      return _i68012sm.News.fromJson(data) as T;
    }
    if (t == _ic7l2zly.NoteItem) {
      return _ic7l2zly.NoteItem.fromJson(data) as T;
    }
    if (t == _i26a4ops.Pace) {
      return _i26a4ops.Pace.fromJson(data) as T;
    }
    if (t == _iswu7b1g.PairCode) {
      return _iswu7b1g.PairCode.fromJson(data) as T;
    }
    if (t == _i5289tap.Phase) {
      return _i5289tap.Phase.fromJson(data) as T;
    }
    if (t == _ig8b4d4j.PieceKind) {
      return _ig8b4d4j.PieceKind.fromJson(data) as T;
    }
    if (t == _ipaifbkf.Plan) {
      return _ipaifbkf.Plan.fromJson(data) as T;
    }
    if (t == _in1itxr2.PlanMember) {
      return _in1itxr2.PlanMember.fromJson(data) as T;
    }
    if (t == _is1x1ljm.PlanPiece) {
      return _is1x1ljm.PlanPiece.fromJson(data) as T;
    }
    if (t == _isaxhi7j.PlanShape) {
      return _isaxhi7j.PlanShape.fromJson(data) as T;
    }
    if (t == _imuqra0a.Player) {
      return _imuqra0a.Player.fromJson(data) as T;
    }
    if (t == _itwnp3r6.PointsView) {
      return _itwnp3r6.PointsView.fromJson(data) as T;
    }
    if (t == _i7ryelxy.PourEntry) {
      return _i7ryelxy.PourEntry.fromJson(data) as T;
    }
    if (t == _id1gf86w.Remake) {
      return _id1gf86w.Remake.fromJson(data) as T;
    }
    if (t == _in40g5uj.Remark) {
      return _in40g5uj.Remark.fromJson(data) as T;
    }
    if (t == _i2t8i3ij.Report) {
      return _i2t8i3ij.Report.fromJson(data) as T;
    }
    if (t == _icf1w22n.Rules) {
      return _icf1w22n.Rules.fromJson(data) as T;
    }
    if (t == _it43ngsy.SeatState) {
      return _it43ngsy.SeatState.fromJson(data) as T;
    }
    if (t == _i0nmdhhy.SeatView) {
      return _i0nmdhhy.SeatView.fromJson(data) as T;
    }
    if (t == _ib7m7yf8.Sitting) {
      return _ib7m7yf8.Sitting.fromJson(data) as T;
    }
    if (t == _iw1yz5wm.SittingPeek) {
      return _iw1yz5wm.SittingPeek.fromJson(data) as T;
    }
    if (t == _ir7zqxi4.TableEvent) {
      return _ir7zqxi4.TableEvent.fromJson(data) as T;
    }
    if (t == _itoy2b8q.TableException) {
      return _itoy2b8q.TableException.fromJson(data) as T;
    }
    if (t == _ivjrsd6a.TableKind) {
      return _ivjrsd6a.TableKind.fromJson(data) as T;
    }
    if (t == _ixq0ncp7.TableState) {
      return _ixq0ncp7.TableState.fromJson(data) as T;
    }
    if (t == _isedp8ai.TableView) {
      return _isedp8ai.TableView.fromJson(data) as T;
    }
    if (t == _imigrc6b.TalkStep) {
      return _imigrc6b.TalkStep.fromJson(data) as T;
    }
    if (t == _ix72jbte.TopicCard) {
      return _ix72jbte.TopicCard.fromJson(data) as T;
    }
    if (t == _iktbengr.TopicSize) {
      return _iktbengr.TopicSize.fromJson(data) as T;
    }
    if (t == _i0nsa51h.Turn) {
      return _i0nsa51h.Turn.fromJson(data) as T;
    }
    if (t == _iau63l5f.Verdict) {
      return _iau63l5f.Verdict.fromJson(data) as T;
    }
    if (t == _is.getType<_ikut2djy.ChitKind?>()) {
      return (data != null ? _ikut2djy.ChitKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijitp6s4.ChitView?>()) {
      return (data != null ? _ijitp6s4.ChitView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in9kea01.Circle?>()) {
      return (data != null ? _in9kea01.Circle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it0k1ed7.CircleMember?>()) {
      return (data != null ? _it0k1ed7.CircleMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iho08cn5.CircleSeat?>()) {
      return (data != null ? _iho08cn5.CircleSeat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8l120dv.CircleView?>()) {
      return (data != null ? _i8l120dv.CircleView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imp9ie0f.Debate?>()) {
      return (data != null ? _imp9ie0f.Debate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i209fny4.Fix?>()) {
      return (data != null ? _i209fny4.Fix.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if12p0rl.Hall?>()) {
      return (data != null ? _if12p0rl.Hall.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiwufhvk.HallEvent?>()) {
      return (data != null ? _iiwufhvk.HallEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii1jwgr2.HallPeek?>()) {
      return (data != null ? _ii1jwgr2.HallPeek.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0fq1uk1.HallReport?>()) {
      return (data != null ? _i0fq1uk1.HallReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ima82y7p.HallSeat?>()) {
      return (data != null ? _ima82y7p.HallSeat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iu59noo7.HallStage?>()) {
      return (data != null ? _iu59noo7.HallStage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9bdqnjf.HallView?>()) {
      return (data != null ? _i9bdqnjf.HallView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io63mlyu.Hand?>()) {
      return (data != null ? _io63mlyu.Hand.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5psaetr.Hat?>()) {
      return (data != null ? _i5psaetr.Hat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0moiy08.Hold?>()) {
      return (data != null ? _i0moiy08.Hold.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iniifodp.LineEntry?>()) {
      return (data != null ? _iniifodp.LineEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i68012sm.News?>()) {
      return (data != null ? _i68012sm.News.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ic7l2zly.NoteItem?>()) {
      return (data != null ? _ic7l2zly.NoteItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i26a4ops.Pace?>()) {
      return (data != null ? _i26a4ops.Pace.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iswu7b1g.PairCode?>()) {
      return (data != null ? _iswu7b1g.PairCode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5289tap.Phase?>()) {
      return (data != null ? _i5289tap.Phase.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ig8b4d4j.PieceKind?>()) {
      return (data != null ? _ig8b4d4j.PieceKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipaifbkf.Plan?>()) {
      return (data != null ? _ipaifbkf.Plan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in1itxr2.PlanMember?>()) {
      return (data != null ? _in1itxr2.PlanMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_is1x1ljm.PlanPiece?>()) {
      return (data != null ? _is1x1ljm.PlanPiece.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_isaxhi7j.PlanShape?>()) {
      return (data != null ? _isaxhi7j.PlanShape.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imuqra0a.Player?>()) {
      return (data != null ? _imuqra0a.Player.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itwnp3r6.PointsView?>()) {
      return (data != null ? _itwnp3r6.PointsView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7ryelxy.PourEntry?>()) {
      return (data != null ? _i7ryelxy.PourEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id1gf86w.Remake?>()) {
      return (data != null ? _id1gf86w.Remake.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in40g5uj.Remark?>()) {
      return (data != null ? _in40g5uj.Remark.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2t8i3ij.Report?>()) {
      return (data != null ? _i2t8i3ij.Report.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icf1w22n.Rules?>()) {
      return (data != null ? _icf1w22n.Rules.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it43ngsy.SeatState?>()) {
      return (data != null ? _it43ngsy.SeatState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0nmdhhy.SeatView?>()) {
      return (data != null ? _i0nmdhhy.SeatView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib7m7yf8.Sitting?>()) {
      return (data != null ? _ib7m7yf8.Sitting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw1yz5wm.SittingPeek?>()) {
      return (data != null ? _iw1yz5wm.SittingPeek.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir7zqxi4.TableEvent?>()) {
      return (data != null ? _ir7zqxi4.TableEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itoy2b8q.TableException?>()) {
      return (data != null ? _itoy2b8q.TableException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivjrsd6a.TableKind?>()) {
      return (data != null ? _ivjrsd6a.TableKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixq0ncp7.TableState?>()) {
      return (data != null ? _ixq0ncp7.TableState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_isedp8ai.TableView?>()) {
      return (data != null ? _isedp8ai.TableView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imigrc6b.TalkStep?>()) {
      return (data != null ? _imigrc6b.TalkStep.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix72jbte.TopicCard?>()) {
      return (data != null ? _ix72jbte.TopicCard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iktbengr.TopicSize?>()) {
      return (data != null ? _iktbengr.TopicSize.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0nsa51h.Turn?>()) {
      return (data != null ? _i0nsa51h.Turn.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iau63l5f.Verdict?>()) {
      return (data != null ? _iau63l5f.Verdict.fromJson(data) : null) as T;
    }
    if (t == List<_iho08cn5.CircleSeat>) {
      return (data as List)
              .map((e) => deserialize<_iho08cn5.CircleSeat>(e))
              .toList()
          as T;
    }
    if (t == List<_ipaifbkf.Plan>) {
      return (data as List).map((e) => deserialize<_ipaifbkf.Plan>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_is1x1ljm.PlanPiece>) {
      return (data as List)
              .map((e) => deserialize<_is1x1ljm.PlanPiece>(e))
              .toList()
          as T;
    }
    if (t == List<_ima82y7p.HallSeat>) {
      return (data as List)
              .map((e) => deserialize<_ima82y7p.HallSeat>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<int?>) {
      return (data as List).map((e) => deserialize<int?>(e)).toList() as T;
    }
    if (t == List<_ii1jwgr2.HallPeek>) {
      return (data as List)
              .map((e) => deserialize<_ii1jwgr2.HallPeek>(e))
              .toList()
          as T;
    }
    if (t == List<_iw1yz5wm.SittingPeek>) {
      return (data as List)
              .map((e) => deserialize<_iw1yz5wm.SittingPeek>(e))
              .toList()
          as T;
    }
    if (t == List<_id1gf86w.Remake>) {
      return (data as List)
              .map((e) => deserialize<_id1gf86w.Remake>(e))
              .toList()
          as T;
    }
    if (t == List<_ijitp6s4.ChitView>) {
      return (data as List)
              .map((e) => deserialize<_ijitp6s4.ChitView>(e))
              .toList()
          as T;
    }
    if (t == List<_i0nmdhhy.SeatView>) {
      return (data as List)
              .map((e) => deserialize<_i0nmdhhy.SeatView>(e))
              .toList()
          as T;
    }
    if (t == List<_itwnp3r6.PointsView>) {
      return (data as List)
              .map((e) => deserialize<_itwnp3r6.PointsView>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == _is.getType<List<double>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<double>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ic7l2zly.NoteItem>) {
      return (data as List)
              .map((e) => deserialize<_ic7l2zly.NoteItem>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_it43ngsy.SeatState>) {
      return (data as List)
              .map((e) => deserialize<_it43ngsy.SeatState>(e))
              .toList()
          as T;
    }
    if (t == List<_ix72jbte.TopicCard>) {
      return (data as List)
              .map((e) => deserialize<_ix72jbte.TopicCard>(e))
              .toList()
          as T;
    }
    if (t == List<_iniifodp.LineEntry>) {
      return (data as List)
              .map((e) => deserialize<_iniifodp.LineEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i7ryelxy.PourEntry>) {
      return (data as List)
              .map((e) => deserialize<_i7ryelxy.PourEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i0moiy08.Hold>) {
      return (data as List).map((e) => deserialize<_i0moiy08.Hold>(e)).toList()
          as T;
    }
    if (t == List<_i2nxppid.CircleView>) {
      return (data as List)
              .map((e) => deserialize<_i2nxppid.CircleView>(e))
              .toList()
          as T;
    }
    if (t == List<_izek7l0x.HallEvent>) {
      return (data as List)
              .map((e) => deserialize<_izek7l0x.HallEvent>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_ilczmhzk.Plan>) {
      return (data as List).map((e) => deserialize<_ilczmhzk.Plan>(e)).toList()
          as T;
    }
    if (t == List<_iaghs2kl.TopicCard>) {
      return (data as List)
              .map((e) => deserialize<_iaghs2kl.TopicCard>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ikut2djy.ChitKind => 'ChitKind',
      _ijitp6s4.ChitView => 'ChitView',
      _in9kea01.Circle => 'Circle',
      _it0k1ed7.CircleMember => 'CircleMember',
      _iho08cn5.CircleSeat => 'CircleSeat',
      _i8l120dv.CircleView => 'CircleView',
      _imp9ie0f.Debate => 'Debate',
      _i209fny4.Fix => 'Fix',
      _if12p0rl.Hall => 'Hall',
      _iiwufhvk.HallEvent => 'HallEvent',
      _ii1jwgr2.HallPeek => 'HallPeek',
      _i0fq1uk1.HallReport => 'HallReport',
      _ima82y7p.HallSeat => 'HallSeat',
      _iu59noo7.HallStage => 'HallStage',
      _i9bdqnjf.HallView => 'HallView',
      _io63mlyu.Hand => 'Hand',
      _i5psaetr.Hat => 'Hat',
      _i0moiy08.Hold => 'Hold',
      _iniifodp.LineEntry => 'LineEntry',
      _i68012sm.News => 'News',
      _ic7l2zly.NoteItem => 'NoteItem',
      _i26a4ops.Pace => 'Pace',
      _iswu7b1g.PairCode => 'PairCode',
      _i5289tap.Phase => 'Phase',
      _ig8b4d4j.PieceKind => 'PieceKind',
      _ipaifbkf.Plan => 'Plan',
      _in1itxr2.PlanMember => 'PlanMember',
      _is1x1ljm.PlanPiece => 'PlanPiece',
      _isaxhi7j.PlanShape => 'PlanShape',
      _imuqra0a.Player => 'Player',
      _itwnp3r6.PointsView => 'PointsView',
      _i7ryelxy.PourEntry => 'PourEntry',
      _id1gf86w.Remake => 'Remake',
      _in40g5uj.Remark => 'Remark',
      _i2t8i3ij.Report => 'Report',
      _icf1w22n.Rules => 'Rules',
      _it43ngsy.SeatState => 'SeatState',
      _i0nmdhhy.SeatView => 'SeatView',
      _ib7m7yf8.Sitting => 'Sitting',
      _iw1yz5wm.SittingPeek => 'SittingPeek',
      _ir7zqxi4.TableEvent => 'TableEvent',
      _itoy2b8q.TableException => 'TableException',
      _ivjrsd6a.TableKind => 'TableKind',
      _ixq0ncp7.TableState => 'TableState',
      _isedp8ai.TableView => 'TableView',
      _imigrc6b.TalkStep => 'TalkStep',
      _ix72jbte.TopicCard => 'TopicCard',
      _iktbengr.TopicSize => 'TopicSize',
      _i0nsa51h.Turn => 'Turn',
      _iau63l5f.Verdict => 'Verdict',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('golmez.', '');
    }

    switch (data) {
      case _ikut2djy.ChitKind():
        return 'ChitKind';
      case _ijitp6s4.ChitView():
        return 'ChitView';
      case _in9kea01.Circle():
        return 'Circle';
      case _it0k1ed7.CircleMember():
        return 'CircleMember';
      case _iho08cn5.CircleSeat():
        return 'CircleSeat';
      case _i8l120dv.CircleView():
        return 'CircleView';
      case _imp9ie0f.Debate():
        return 'Debate';
      case _i209fny4.Fix():
        return 'Fix';
      case _if12p0rl.Hall():
        return 'Hall';
      case _iiwufhvk.HallEvent():
        return 'HallEvent';
      case _ii1jwgr2.HallPeek():
        return 'HallPeek';
      case _i0fq1uk1.HallReport():
        return 'HallReport';
      case _ima82y7p.HallSeat():
        return 'HallSeat';
      case _iu59noo7.HallStage():
        return 'HallStage';
      case _i9bdqnjf.HallView():
        return 'HallView';
      case _io63mlyu.Hand():
        return 'Hand';
      case _i5psaetr.Hat():
        return 'Hat';
      case _i0moiy08.Hold():
        return 'Hold';
      case _iniifodp.LineEntry():
        return 'LineEntry';
      case _i68012sm.News():
        return 'News';
      case _ic7l2zly.NoteItem():
        return 'NoteItem';
      case _i26a4ops.Pace():
        return 'Pace';
      case _iswu7b1g.PairCode():
        return 'PairCode';
      case _i5289tap.Phase():
        return 'Phase';
      case _ig8b4d4j.PieceKind():
        return 'PieceKind';
      case _ipaifbkf.Plan():
        return 'Plan';
      case _in1itxr2.PlanMember():
        return 'PlanMember';
      case _is1x1ljm.PlanPiece():
        return 'PlanPiece';
      case _isaxhi7j.PlanShape():
        return 'PlanShape';
      case _imuqra0a.Player():
        return 'Player';
      case _itwnp3r6.PointsView():
        return 'PointsView';
      case _i7ryelxy.PourEntry():
        return 'PourEntry';
      case _id1gf86w.Remake():
        return 'Remake';
      case _in40g5uj.Remark():
        return 'Remark';
      case _i2t8i3ij.Report():
        return 'Report';
      case _icf1w22n.Rules():
        return 'Rules';
      case _it43ngsy.SeatState():
        return 'SeatState';
      case _i0nmdhhy.SeatView():
        return 'SeatView';
      case _ib7m7yf8.Sitting():
        return 'Sitting';
      case _iw1yz5wm.SittingPeek():
        return 'SittingPeek';
      case _ir7zqxi4.TableEvent():
        return 'TableEvent';
      case _itoy2b8q.TableException():
        return 'TableException';
      case _ivjrsd6a.TableKind():
        return 'TableKind';
      case _ixq0ncp7.TableState():
        return 'TableState';
      case _isedp8ai.TableView():
        return 'TableView';
      case _imigrc6b.TalkStep():
        return 'TalkStep';
      case _ix72jbte.TopicCard():
        return 'TopicCard';
      case _iktbengr.TopicSize():
        return 'TopicSize';
      case _i0nsa51h.Turn():
        return 'Turn';
      case _iau63l5f.Verdict():
        return 'Verdict';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ChitKind') {
      return deserialize<_ikut2djy.ChitKind>(data['data']);
    }
    if (dataClassName == 'ChitView') {
      return deserialize<_ijitp6s4.ChitView>(data['data']);
    }
    if (dataClassName == 'Circle') {
      return deserialize<_in9kea01.Circle>(data['data']);
    }
    if (dataClassName == 'CircleMember') {
      return deserialize<_it0k1ed7.CircleMember>(data['data']);
    }
    if (dataClassName == 'CircleSeat') {
      return deserialize<_iho08cn5.CircleSeat>(data['data']);
    }
    if (dataClassName == 'CircleView') {
      return deserialize<_i8l120dv.CircleView>(data['data']);
    }
    if (dataClassName == 'Debate') {
      return deserialize<_imp9ie0f.Debate>(data['data']);
    }
    if (dataClassName == 'Fix') {
      return deserialize<_i209fny4.Fix>(data['data']);
    }
    if (dataClassName == 'Hall') {
      return deserialize<_if12p0rl.Hall>(data['data']);
    }
    if (dataClassName == 'HallEvent') {
      return deserialize<_iiwufhvk.HallEvent>(data['data']);
    }
    if (dataClassName == 'HallPeek') {
      return deserialize<_ii1jwgr2.HallPeek>(data['data']);
    }
    if (dataClassName == 'HallReport') {
      return deserialize<_i0fq1uk1.HallReport>(data['data']);
    }
    if (dataClassName == 'HallSeat') {
      return deserialize<_ima82y7p.HallSeat>(data['data']);
    }
    if (dataClassName == 'HallStage') {
      return deserialize<_iu59noo7.HallStage>(data['data']);
    }
    if (dataClassName == 'HallView') {
      return deserialize<_i9bdqnjf.HallView>(data['data']);
    }
    if (dataClassName == 'Hand') {
      return deserialize<_io63mlyu.Hand>(data['data']);
    }
    if (dataClassName == 'Hat') {
      return deserialize<_i5psaetr.Hat>(data['data']);
    }
    if (dataClassName == 'Hold') {
      return deserialize<_i0moiy08.Hold>(data['data']);
    }
    if (dataClassName == 'LineEntry') {
      return deserialize<_iniifodp.LineEntry>(data['data']);
    }
    if (dataClassName == 'News') {
      return deserialize<_i68012sm.News>(data['data']);
    }
    if (dataClassName == 'NoteItem') {
      return deserialize<_ic7l2zly.NoteItem>(data['data']);
    }
    if (dataClassName == 'Pace') {
      return deserialize<_i26a4ops.Pace>(data['data']);
    }
    if (dataClassName == 'PairCode') {
      return deserialize<_iswu7b1g.PairCode>(data['data']);
    }
    if (dataClassName == 'Phase') {
      return deserialize<_i5289tap.Phase>(data['data']);
    }
    if (dataClassName == 'PieceKind') {
      return deserialize<_ig8b4d4j.PieceKind>(data['data']);
    }
    if (dataClassName == 'Plan') {
      return deserialize<_ipaifbkf.Plan>(data['data']);
    }
    if (dataClassName == 'PlanMember') {
      return deserialize<_in1itxr2.PlanMember>(data['data']);
    }
    if (dataClassName == 'PlanPiece') {
      return deserialize<_is1x1ljm.PlanPiece>(data['data']);
    }
    if (dataClassName == 'PlanShape') {
      return deserialize<_isaxhi7j.PlanShape>(data['data']);
    }
    if (dataClassName == 'Player') {
      return deserialize<_imuqra0a.Player>(data['data']);
    }
    if (dataClassName == 'PointsView') {
      return deserialize<_itwnp3r6.PointsView>(data['data']);
    }
    if (dataClassName == 'PourEntry') {
      return deserialize<_i7ryelxy.PourEntry>(data['data']);
    }
    if (dataClassName == 'Remake') {
      return deserialize<_id1gf86w.Remake>(data['data']);
    }
    if (dataClassName == 'Remark') {
      return deserialize<_in40g5uj.Remark>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_i2t8i3ij.Report>(data['data']);
    }
    if (dataClassName == 'Rules') {
      return deserialize<_icf1w22n.Rules>(data['data']);
    }
    if (dataClassName == 'SeatState') {
      return deserialize<_it43ngsy.SeatState>(data['data']);
    }
    if (dataClassName == 'SeatView') {
      return deserialize<_i0nmdhhy.SeatView>(data['data']);
    }
    if (dataClassName == 'Sitting') {
      return deserialize<_ib7m7yf8.Sitting>(data['data']);
    }
    if (dataClassName == 'SittingPeek') {
      return deserialize<_iw1yz5wm.SittingPeek>(data['data']);
    }
    if (dataClassName == 'TableEvent') {
      return deserialize<_ir7zqxi4.TableEvent>(data['data']);
    }
    if (dataClassName == 'TableException') {
      return deserialize<_itoy2b8q.TableException>(data['data']);
    }
    if (dataClassName == 'TableKind') {
      return deserialize<_ivjrsd6a.TableKind>(data['data']);
    }
    if (dataClassName == 'TableState') {
      return deserialize<_ixq0ncp7.TableState>(data['data']);
    }
    if (dataClassName == 'TableView') {
      return deserialize<_isedp8ai.TableView>(data['data']);
    }
    if (dataClassName == 'TalkStep') {
      return deserialize<_imigrc6b.TalkStep>(data['data']);
    }
    if (dataClassName == 'TopicCard') {
      return deserialize<_ix72jbte.TopicCard>(data['data']);
    }
    if (dataClassName == 'TopicSize') {
      return deserialize<_iktbengr.TopicSize>(data['data']);
    }
    if (dataClassName == 'Turn') {
      return deserialize<_i0nsa51h.Turn>(data['data']);
    }
    if (dataClassName == 'Verdict') {
      return deserialize<_iau63l5f.Verdict>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('golmez', this);
    _iacs.Protocol().registerHostProtocol('golmez', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _in9kea01.Circle:
        return _in9kea01.Circle.t;
      case _it0k1ed7.CircleMember:
        return _it0k1ed7.CircleMember.t;
      case _if12p0rl.Hall:
        return _if12p0rl.Hall.t;
      case _ipaifbkf.Plan:
        return _ipaifbkf.Plan.t;
      case _in1itxr2.PlanMember:
        return _in1itxr2.PlanMember.t;
      case _imuqra0a.Player:
        return _imuqra0a.Player.t;
      case _i2t8i3ij.Report:
        return _i2t8i3ij.Report.t;
      case _ib7m7yf8.Sitting:
        return _ib7m7yf8.Sitting.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'golmez';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
