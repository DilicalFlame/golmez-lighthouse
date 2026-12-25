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
import 'package:golmez_client/src/protocol/circle_view.dart' as _izqfsi5q;
import 'package:golmez_client/src/protocol/entry_view.dart' as _itn1ko08;
import 'package:golmez_client/src/protocol/gift_code.dart' as _itvbmjbm;
import 'package:golmez_client/src/protocol/hall_event.dart' as _izuj0zi0;
import 'package:golmez_client/src/protocol/lab_plan.dart' as _ivn0dh4o;
import 'package:golmez_client/src/protocol/plan.dart' as _ijcl09oj;
import 'package:golmez_client/src/protocol/problem_view.dart' as _iljl3fgj;
import 'package:golmez_client/src/protocol/receipt.dart' as _iksqzib0;
import 'package:golmez_client/src/protocol/report_row.dart' as _ikrjzdrc;
import 'package:golmez_client/src/protocol/shop_item.dart' as _isusijdh;
import 'package:golmez_client/src/protocol/sitting_peek.dart' as _i6uj90z4;
import 'package:golmez_client/src/protocol/topic_card.dart' as _iy2n494p;
import 'package:golmez_client/src/protocol/topic_row.dart' as _i6g0ilnm;
import 'package:golmez_client/src/protocol/week_plan.dart' as _ii60p8rq;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'chit_kind.dart' as _ikut2djy;
import 'chit_view.dart' as _ijitp6s4;
import 'circle_seat.dart' as _iho08cn5;
import 'circle_view.dart' as _i8l120dv;
import 'cost_view.dart' as _iwz0zkvg;
import 'debate.dart' as _imp9ie0f;
import 'entry_view.dart' as _io0vojh4;
import 'fix.dart' as _i209fny4;
import 'gift_code.dart' as _iukpqi8g;
import 'guest_view.dart' as _icpogrho;
import 'hall_event.dart' as _iiwufhvk;
import 'hall_peek.dart' as _ii1jwgr2;
import 'hall_report.dart' as _i0fq1uk1;
import 'hall_seat.dart' as _ima82y7p;
import 'hall_stage.dart' as _iu59noo7;
import 'hall_view.dart' as _i9bdqnjf;
import 'hand.dart' as _io63mlyu;
import 'hat.dart' as _i5psaetr;
import 'hold.dart' as _i0moiy08;
import 'lab_plan.dart' as _imhqft9h;
import 'line_entry.dart' as _iniifodp;
import 'near.dart' as _igqc5dwk;
import 'near_call.dart' as _ijn8fszo;
import 'near_person.dart' as _ih56f6nt;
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
import 'present.dart' as _id9g339h;
import 'problem_view.dart' as _ietd2j6o;
import 'receipt.dart' as _iycfxok2;
import 'remake.dart' as _id1gf86w;
import 'remark.dart' as _in40g5uj;
import 'report.dart' as _i2t8i3ij;
import 'report_row.dart' as _iy9cpz1d;
import 'rules.dart' as _icf1w22n;
import 'seat_view.dart' as _i0nmdhhy;
import 'sent_chit.dart' as _im2t4ljx;
import 'shop_item.dart' as _imoj6rw4;
import 'sitting.dart' as _ib7m7yf8;
import 'sitting_peek.dart' as _iw1yz5wm;
import 'table_event.dart' as _ir7zqxi4;
import 'table_exception.dart' as _itoy2b8q;
import 'table_kind.dart' as _ivjrsd6a;
import 'table_view.dart' as _isedp8ai;
import 'talk_step.dart' as _imigrc6b;
import 'tonight.dart' as _iow1kl2x;
import 'topic_card.dart' as _ix72jbte;
import 'topic_row.dart' as _ipi7yegt;
import 'topic_size.dart' as _iktbengr;
import 'topic_state.dart' as _ipm56fv9;
import 'turn.dart' as _i0nsa51h;
import 'usage_day.dart' as _i0je6fpj;
import 'verdict.dart' as _iau63l5f;
import 'week_plan.dart' as _ijcnuxix;
export 'chit_kind.dart';
export 'chit_view.dart';
export 'circle_seat.dart';
export 'circle_view.dart';
export 'cost_view.dart';
export 'debate.dart';
export 'entry_view.dart';
export 'fix.dart';
export 'gift_code.dart';
export 'guest_view.dart';
export 'hall_event.dart';
export 'hall_peek.dart';
export 'hall_report.dart';
export 'hall_seat.dart';
export 'hall_stage.dart';
export 'hall_view.dart';
export 'hand.dart';
export 'hat.dart';
export 'hold.dart';
export 'lab_plan.dart';
export 'line_entry.dart';
export 'near.dart';
export 'near_call.dart';
export 'near_person.dart';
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
export 'present.dart';
export 'problem_view.dart';
export 'receipt.dart';
export 'remake.dart';
export 'remark.dart';
export 'report.dart';
export 'report_row.dart';
export 'rules.dart';
export 'seat_view.dart';
export 'sent_chit.dart';
export 'shop_item.dart';
export 'sitting.dart';
export 'sitting_peek.dart';
export 'table_event.dart';
export 'table_exception.dart';
export 'table_kind.dart';
export 'table_view.dart';
export 'talk_step.dart';
export 'tonight.dart';
export 'topic_card.dart';
export 'topic_row.dart';
export 'topic_size.dart';
export 'topic_state.dart';
export 'turn.dart';
export 'usage_day.dart';
export 'verdict.dart';
export 'week_plan.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ikut2djy.ChitKind>,
          _isc.getType<_ijitp6s4.ChitView>,
          _isc.getType<_iho08cn5.CircleSeat>,
          _isc.getType<_i8l120dv.CircleView>,
          _isc.getType<_iwz0zkvg.CostView>,
          _isc.getType<_imp9ie0f.Debate>,
          _isc.getType<_io0vojh4.EntryView>,
          _isc.getType<_i209fny4.Fix>,
          _isc.getType<_iukpqi8g.GiftCode>,
          _isc.getType<_icpogrho.GuestView>,
          _isc.getType<_iiwufhvk.HallEvent>,
          _isc.getType<_ii1jwgr2.HallPeek>,
          _isc.getType<_i0fq1uk1.HallReport>,
          _isc.getType<_ima82y7p.HallSeat>,
          _isc.getType<_iu59noo7.HallStage>,
          _isc.getType<_i9bdqnjf.HallView>,
          _isc.getType<_io63mlyu.Hand>,
          _isc.getType<_i5psaetr.Hat>,
          _isc.getType<_i0moiy08.Hold>,
          _isc.getType<_imhqft9h.LabPlan>,
          _isc.getType<_iniifodp.LineEntry>,
          _isc.getType<_igqc5dwk.Near>,
          _isc.getType<_ijn8fszo.NearCall>,
          _isc.getType<_ih56f6nt.NearPerson>,
          _isc.getType<_i68012sm.News>,
          _isc.getType<_ic7l2zly.NoteItem>,
          _isc.getType<_i26a4ops.Pace>,
          _isc.getType<_iswu7b1g.PairCode>,
          _isc.getType<_i5289tap.Phase>,
          _isc.getType<_ig8b4d4j.PieceKind>,
          _isc.getType<_ipaifbkf.Plan>,
          _isc.getType<_in1itxr2.PlanMember>,
          _isc.getType<_is1x1ljm.PlanPiece>,
          _isc.getType<_isaxhi7j.PlanShape>,
          _isc.getType<_imuqra0a.Player>,
          _isc.getType<_itwnp3r6.PointsView>,
          _isc.getType<_id9g339h.Present>,
          _isc.getType<_ietd2j6o.ProblemView>,
          _isc.getType<_iycfxok2.Receipt>,
          _isc.getType<_id1gf86w.Remake>,
          _isc.getType<_in40g5uj.Remark>,
          _isc.getType<_i2t8i3ij.Report>,
          _isc.getType<_iy9cpz1d.ReportRow>,
          _isc.getType<_icf1w22n.Rules>,
          _isc.getType<_i0nmdhhy.SeatView>,
          _isc.getType<_im2t4ljx.SentChit>,
          _isc.getType<_imoj6rw4.ShopItem>,
          _isc.getType<_ib7m7yf8.Sitting>,
          _isc.getType<_iw1yz5wm.SittingPeek>,
          _isc.getType<_ir7zqxi4.TableEvent>,
          _isc.getType<_itoy2b8q.TableException>,
          _isc.getType<_ivjrsd6a.TableKind>,
          _isc.getType<_isedp8ai.TableView>,
          _isc.getType<_imigrc6b.TalkStep>,
          _isc.getType<_iow1kl2x.Tonight>,
          _isc.getType<_ix72jbte.TopicCard>,
          _isc.getType<_ipi7yegt.TopicRow>,
          _isc.getType<_iktbengr.TopicSize>,
          _isc.getType<_ipm56fv9.TopicState>,
          _isc.getType<_i0nsa51h.Turn>,
          _isc.getType<_i0je6fpj.UsageDay>,
          _isc.getType<_iau63l5f.Verdict>,
          _isc.getType<_ijcnuxix.WeekPlan>,
          _isc.getType<_ikut2djy.ChitKind?>,
          _isc.getType<_ijitp6s4.ChitView?>,
          _isc.getType<_iho08cn5.CircleSeat?>,
          _isc.getType<_i8l120dv.CircleView?>,
          _isc.getType<_iwz0zkvg.CostView?>,
          _isc.getType<_imp9ie0f.Debate?>,
          _isc.getType<_io0vojh4.EntryView?>,
          _isc.getType<_i209fny4.Fix?>,
          _isc.getType<_iukpqi8g.GiftCode?>,
          _isc.getType<_icpogrho.GuestView?>,
          _isc.getType<_iiwufhvk.HallEvent?>,
          _isc.getType<_ii1jwgr2.HallPeek?>,
          _isc.getType<_i0fq1uk1.HallReport?>,
          _isc.getType<_ima82y7p.HallSeat?>,
          _isc.getType<_iu59noo7.HallStage?>,
          _isc.getType<_i9bdqnjf.HallView?>,
          _isc.getType<_io63mlyu.Hand?>,
          _isc.getType<_i5psaetr.Hat?>,
          _isc.getType<_i0moiy08.Hold?>,
          _isc.getType<_imhqft9h.LabPlan?>,
          _isc.getType<_iniifodp.LineEntry?>,
          _isc.getType<_igqc5dwk.Near?>,
          _isc.getType<_ijn8fszo.NearCall?>,
          _isc.getType<_ih56f6nt.NearPerson?>,
          _isc.getType<_i68012sm.News?>,
          _isc.getType<_ic7l2zly.NoteItem?>,
          _isc.getType<_i26a4ops.Pace?>,
          _isc.getType<_iswu7b1g.PairCode?>,
          _isc.getType<_i5289tap.Phase?>,
          _isc.getType<_ig8b4d4j.PieceKind?>,
          _isc.getType<_ipaifbkf.Plan?>,
          _isc.getType<_in1itxr2.PlanMember?>,
          _isc.getType<_is1x1ljm.PlanPiece?>,
          _isc.getType<_isaxhi7j.PlanShape?>,
          _isc.getType<_imuqra0a.Player?>,
          _isc.getType<_itwnp3r6.PointsView?>,
          _isc.getType<_id9g339h.Present?>,
          _isc.getType<_ietd2j6o.ProblemView?>,
          _isc.getType<_iycfxok2.Receipt?>,
          _isc.getType<_id1gf86w.Remake?>,
          _isc.getType<_in40g5uj.Remark?>,
          _isc.getType<_i2t8i3ij.Report?>,
          _isc.getType<_iy9cpz1d.ReportRow?>,
          _isc.getType<_icf1w22n.Rules?>,
          _isc.getType<_i0nmdhhy.SeatView?>,
          _isc.getType<_im2t4ljx.SentChit?>,
          _isc.getType<_imoj6rw4.ShopItem?>,
          _isc.getType<_ib7m7yf8.Sitting?>,
          _isc.getType<_iw1yz5wm.SittingPeek?>,
          _isc.getType<_ir7zqxi4.TableEvent?>,
          _isc.getType<_itoy2b8q.TableException?>,
          _isc.getType<_ivjrsd6a.TableKind?>,
          _isc.getType<_isedp8ai.TableView?>,
          _isc.getType<_imigrc6b.TalkStep?>,
          _isc.getType<_iow1kl2x.Tonight?>,
          _isc.getType<_ix72jbte.TopicCard?>,
          _isc.getType<_ipi7yegt.TopicRow?>,
          _isc.getType<_iktbengr.TopicSize?>,
          _isc.getType<_ipm56fv9.TopicState?>,
          _isc.getType<_i0nsa51h.Turn?>,
          _isc.getType<_i0je6fpj.UsageDay?>,
          _isc.getType<_iau63l5f.Verdict?>,
          _isc.getType<_ijcnuxix.WeekPlan?>,
          _isc.getType<List<_iho08cn5.CircleSeat>>,
          _isc.getType<List<_ipaifbkf.Plan>>,
          _isc.getType<List<_i0je6fpj.UsageDay>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_is1x1ljm.PlanPiece>>,
          _isc.getType<List<int>>,
          _isc.getType<List<int?>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_ima82y7p.HallSeat>>,
          _isc.getType<List<_ii1jwgr2.HallPeek>>,
          _isc.getType<List<_ih56f6nt.NearPerson>>,
          _isc.getType<List<_iw1yz5wm.SittingPeek>>,
          _isc.getType<List<_id1gf86w.Remake>>,
          _isc.getType<List<_ijitp6s4.ChitView>>,
          _isc.getType<List<_i0nmdhhy.SeatView>>,
          _isc.getType<List<_itwnp3r6.PointsView>>,
          _isc.getType<List<int>?>,
          _isc.getType<List<double>>,
          _isc.getType<List<double>?>,
          _isc.getType<List<_io0vojh4.EntryView>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_ix72jbte.TopicCard>>,
          _isc.getType<List<_ic7l2zly.NoteItem>>,
          _isc.getType<List<_isaxhi7j.PlanShape>>,
          _isc.getType<List<_isaxhi7j.PlanShape>?>,
          _isc.getType<List<_i0moiy08.Hold>>,
          _isc.getType<List<_icpogrho.GuestView>>,
          _isc.getType<List<_im2t4ljx.SentChit>>,
          _isc.getType<List<_izqfsi5q.CircleView>>,
          _isc.getType<List<_izuj0zi0.HallEvent>>,
          _isc.getType<List<_i6g0ilnm.TopicRow>>,
          _isc.getType<List<_ijcl09oj.Plan>>,
          _isc.getType<List<_ikrjzdrc.ReportRow>>,
          _isc.getType<Map<String, bool>>,
          _isc.getType<List<_itvbmjbm.GiftCode>>,
          _isc.getType<List<_ivn0dh4o.LabPlan>>,
          _isc.getType<List<_i6uj90z4.SittingPeek>>,
          _isc.getType<List<_ii60p8rq.WeekPlan>>,
          _isc.getType<List<_iljl3fgj.ProblemView>>,
          _isc.getType<List<_itn1ko08.EntryView>>,
          _isc.getType<Map<int, String>>,
          _isc.getType<List<_isusijdh.ShopItem>>,
          _isc.getType<List<_iksqzib0.Receipt>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_iy2n494p.TopicCard>>,
          _isc.getType<List<String>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ChitKind',
          'ChitView',
          'CircleSeat',
          'CircleView',
          'CostView',
          'Debate',
          'EntryView',
          'Fix',
          'GiftCode',
          'GuestView',
          'HallEvent',
          'HallPeek',
          'HallReport',
          'HallSeat',
          'HallStage',
          'HallView',
          'Hand',
          'Hat',
          'Hold',
          'LabPlan',
          'LineEntry',
          'Near',
          'NearCall',
          'NearPerson',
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
          'Present',
          'ProblemView',
          'Receipt',
          'Remake',
          'Remark',
          'Report',
          'ReportRow',
          'Rules',
          'SeatView',
          'SentChit',
          'ShopItem',
          'Sitting',
          'SittingPeek',
          'TableEvent',
          'TableException',
          'TableKind',
          'TableView',
          'TalkStep',
          'Tonight',
          'TopicCard',
          'TopicRow',
          'TopicSize',
          'TopicState',
          'Turn',
          'UsageDay',
          'Verdict',
          'WeekPlan',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _iho08cn5.CircleSeat) {
      return _iho08cn5.CircleSeat.fromJson(data) as T;
    }
    if (t == _i8l120dv.CircleView) {
      return _i8l120dv.CircleView.fromJson(data) as T;
    }
    if (t == _iwz0zkvg.CostView) {
      return _iwz0zkvg.CostView.fromJson(data) as T;
    }
    if (t == _imp9ie0f.Debate) {
      return _imp9ie0f.Debate.fromJson(data) as T;
    }
    if (t == _io0vojh4.EntryView) {
      return _io0vojh4.EntryView.fromJson(data) as T;
    }
    if (t == _i209fny4.Fix) {
      return _i209fny4.Fix.fromJson(data) as T;
    }
    if (t == _iukpqi8g.GiftCode) {
      return _iukpqi8g.GiftCode.fromJson(data) as T;
    }
    if (t == _icpogrho.GuestView) {
      return _icpogrho.GuestView.fromJson(data) as T;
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
    if (t == _imhqft9h.LabPlan) {
      return _imhqft9h.LabPlan.fromJson(data) as T;
    }
    if (t == _iniifodp.LineEntry) {
      return _iniifodp.LineEntry.fromJson(data) as T;
    }
    if (t == _igqc5dwk.Near) {
      return _igqc5dwk.Near.fromJson(data) as T;
    }
    if (t == _ijn8fszo.NearCall) {
      return _ijn8fszo.NearCall.fromJson(data) as T;
    }
    if (t == _ih56f6nt.NearPerson) {
      return _ih56f6nt.NearPerson.fromJson(data) as T;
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
    if (t == _id9g339h.Present) {
      return _id9g339h.Present.fromJson(data) as T;
    }
    if (t == _ietd2j6o.ProblemView) {
      return _ietd2j6o.ProblemView.fromJson(data) as T;
    }
    if (t == _iycfxok2.Receipt) {
      return _iycfxok2.Receipt.fromJson(data) as T;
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
    if (t == _iy9cpz1d.ReportRow) {
      return _iy9cpz1d.ReportRow.fromJson(data) as T;
    }
    if (t == _icf1w22n.Rules) {
      return _icf1w22n.Rules.fromJson(data) as T;
    }
    if (t == _i0nmdhhy.SeatView) {
      return _i0nmdhhy.SeatView.fromJson(data) as T;
    }
    if (t == _im2t4ljx.SentChit) {
      return _im2t4ljx.SentChit.fromJson(data) as T;
    }
    if (t == _imoj6rw4.ShopItem) {
      return _imoj6rw4.ShopItem.fromJson(data) as T;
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
    if (t == _isedp8ai.TableView) {
      return _isedp8ai.TableView.fromJson(data) as T;
    }
    if (t == _imigrc6b.TalkStep) {
      return _imigrc6b.TalkStep.fromJson(data) as T;
    }
    if (t == _iow1kl2x.Tonight) {
      return _iow1kl2x.Tonight.fromJson(data) as T;
    }
    if (t == _ix72jbte.TopicCard) {
      return _ix72jbte.TopicCard.fromJson(data) as T;
    }
    if (t == _ipi7yegt.TopicRow) {
      return _ipi7yegt.TopicRow.fromJson(data) as T;
    }
    if (t == _iktbengr.TopicSize) {
      return _iktbengr.TopicSize.fromJson(data) as T;
    }
    if (t == _ipm56fv9.TopicState) {
      return _ipm56fv9.TopicState.fromJson(data) as T;
    }
    if (t == _i0nsa51h.Turn) {
      return _i0nsa51h.Turn.fromJson(data) as T;
    }
    if (t == _i0je6fpj.UsageDay) {
      return _i0je6fpj.UsageDay.fromJson(data) as T;
    }
    if (t == _iau63l5f.Verdict) {
      return _iau63l5f.Verdict.fromJson(data) as T;
    }
    if (t == _ijcnuxix.WeekPlan) {
      return _ijcnuxix.WeekPlan.fromJson(data) as T;
    }
    if (t == _isc.getType<_ikut2djy.ChitKind?>()) {
      return (data != null ? _ikut2djy.ChitKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijitp6s4.ChitView?>()) {
      return (data != null ? _ijitp6s4.ChitView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iho08cn5.CircleSeat?>()) {
      return (data != null ? _iho08cn5.CircleSeat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8l120dv.CircleView?>()) {
      return (data != null ? _i8l120dv.CircleView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwz0zkvg.CostView?>()) {
      return (data != null ? _iwz0zkvg.CostView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imp9ie0f.Debate?>()) {
      return (data != null ? _imp9ie0f.Debate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io0vojh4.EntryView?>()) {
      return (data != null ? _io0vojh4.EntryView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i209fny4.Fix?>()) {
      return (data != null ? _i209fny4.Fix.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iukpqi8g.GiftCode?>()) {
      return (data != null ? _iukpqi8g.GiftCode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icpogrho.GuestView?>()) {
      return (data != null ? _icpogrho.GuestView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiwufhvk.HallEvent?>()) {
      return (data != null ? _iiwufhvk.HallEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii1jwgr2.HallPeek?>()) {
      return (data != null ? _ii1jwgr2.HallPeek.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0fq1uk1.HallReport?>()) {
      return (data != null ? _i0fq1uk1.HallReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ima82y7p.HallSeat?>()) {
      return (data != null ? _ima82y7p.HallSeat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu59noo7.HallStage?>()) {
      return (data != null ? _iu59noo7.HallStage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9bdqnjf.HallView?>()) {
      return (data != null ? _i9bdqnjf.HallView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io63mlyu.Hand?>()) {
      return (data != null ? _io63mlyu.Hand.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5psaetr.Hat?>()) {
      return (data != null ? _i5psaetr.Hat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0moiy08.Hold?>()) {
      return (data != null ? _i0moiy08.Hold.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imhqft9h.LabPlan?>()) {
      return (data != null ? _imhqft9h.LabPlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iniifodp.LineEntry?>()) {
      return (data != null ? _iniifodp.LineEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igqc5dwk.Near?>()) {
      return (data != null ? _igqc5dwk.Near.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijn8fszo.NearCall?>()) {
      return (data != null ? _ijn8fszo.NearCall.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih56f6nt.NearPerson?>()) {
      return (data != null ? _ih56f6nt.NearPerson.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i68012sm.News?>()) {
      return (data != null ? _i68012sm.News.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic7l2zly.NoteItem?>()) {
      return (data != null ? _ic7l2zly.NoteItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i26a4ops.Pace?>()) {
      return (data != null ? _i26a4ops.Pace.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iswu7b1g.PairCode?>()) {
      return (data != null ? _iswu7b1g.PairCode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5289tap.Phase?>()) {
      return (data != null ? _i5289tap.Phase.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ig8b4d4j.PieceKind?>()) {
      return (data != null ? _ig8b4d4j.PieceKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipaifbkf.Plan?>()) {
      return (data != null ? _ipaifbkf.Plan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in1itxr2.PlanMember?>()) {
      return (data != null ? _in1itxr2.PlanMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is1x1ljm.PlanPiece?>()) {
      return (data != null ? _is1x1ljm.PlanPiece.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isaxhi7j.PlanShape?>()) {
      return (data != null ? _isaxhi7j.PlanShape.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imuqra0a.Player?>()) {
      return (data != null ? _imuqra0a.Player.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itwnp3r6.PointsView?>()) {
      return (data != null ? _itwnp3r6.PointsView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_id9g339h.Present?>()) {
      return (data != null ? _id9g339h.Present.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ietd2j6o.ProblemView?>()) {
      return (data != null ? _ietd2j6o.ProblemView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iycfxok2.Receipt?>()) {
      return (data != null ? _iycfxok2.Receipt.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_id1gf86w.Remake?>()) {
      return (data != null ? _id1gf86w.Remake.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in40g5uj.Remark?>()) {
      return (data != null ? _in40g5uj.Remark.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2t8i3ij.Report?>()) {
      return (data != null ? _i2t8i3ij.Report.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy9cpz1d.ReportRow?>()) {
      return (data != null ? _iy9cpz1d.ReportRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icf1w22n.Rules?>()) {
      return (data != null ? _icf1w22n.Rules.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0nmdhhy.SeatView?>()) {
      return (data != null ? _i0nmdhhy.SeatView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_im2t4ljx.SentChit?>()) {
      return (data != null ? _im2t4ljx.SentChit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imoj6rw4.ShopItem?>()) {
      return (data != null ? _imoj6rw4.ShopItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ib7m7yf8.Sitting?>()) {
      return (data != null ? _ib7m7yf8.Sitting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw1yz5wm.SittingPeek?>()) {
      return (data != null ? _iw1yz5wm.SittingPeek.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir7zqxi4.TableEvent?>()) {
      return (data != null ? _ir7zqxi4.TableEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itoy2b8q.TableException?>()) {
      return (data != null ? _itoy2b8q.TableException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivjrsd6a.TableKind?>()) {
      return (data != null ? _ivjrsd6a.TableKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isedp8ai.TableView?>()) {
      return (data != null ? _isedp8ai.TableView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imigrc6b.TalkStep?>()) {
      return (data != null ? _imigrc6b.TalkStep.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iow1kl2x.Tonight?>()) {
      return (data != null ? _iow1kl2x.Tonight.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix72jbte.TopicCard?>()) {
      return (data != null ? _ix72jbte.TopicCard.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipi7yegt.TopicRow?>()) {
      return (data != null ? _ipi7yegt.TopicRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iktbengr.TopicSize?>()) {
      return (data != null ? _iktbengr.TopicSize.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipm56fv9.TopicState?>()) {
      return (data != null ? _ipm56fv9.TopicState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0nsa51h.Turn?>()) {
      return (data != null ? _i0nsa51h.Turn.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0je6fpj.UsageDay?>()) {
      return (data != null ? _i0je6fpj.UsageDay.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iau63l5f.Verdict?>()) {
      return (data != null ? _iau63l5f.Verdict.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijcnuxix.WeekPlan?>()) {
      return (data != null ? _ijcnuxix.WeekPlan.fromJson(data) : null) as T;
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
    if (t == List<_i0je6fpj.UsageDay>) {
      return (data as List)
              .map((e) => deserialize<_i0je6fpj.UsageDay>(e))
              .toList()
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
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<int?>) {
      return (data as List).map((e) => deserialize<int?>(e)).toList() as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_ima82y7p.HallSeat>) {
      return (data as List)
              .map((e) => deserialize<_ima82y7p.HallSeat>(e))
              .toList()
          as T;
    }
    if (t == List<_ii1jwgr2.HallPeek>) {
      return (data as List)
              .map((e) => deserialize<_ii1jwgr2.HallPeek>(e))
              .toList()
          as T;
    }
    if (t == List<_ih56f6nt.NearPerson>) {
      return (data as List)
              .map((e) => deserialize<_ih56f6nt.NearPerson>(e))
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
    if (t == _isc.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == _isc.getType<List<double>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<double>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_io0vojh4.EntryView>) {
      return (data as List)
              .map((e) => deserialize<_io0vojh4.EntryView>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ix72jbte.TopicCard>) {
      return (data as List)
              .map((e) => deserialize<_ix72jbte.TopicCard>(e))
              .toList()
          as T;
    }
    if (t == List<_ic7l2zly.NoteItem>) {
      return (data as List)
              .map((e) => deserialize<_ic7l2zly.NoteItem>(e))
              .toList()
          as T;
    }
    if (t == List<_isaxhi7j.PlanShape>) {
      return (data as List)
              .map((e) => deserialize<_isaxhi7j.PlanShape>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_isaxhi7j.PlanShape>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_isaxhi7j.PlanShape>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i0moiy08.Hold>) {
      return (data as List).map((e) => deserialize<_i0moiy08.Hold>(e)).toList()
          as T;
    }
    if (t == List<_icpogrho.GuestView>) {
      return (data as List)
              .map((e) => deserialize<_icpogrho.GuestView>(e))
              .toList()
          as T;
    }
    if (t == List<_im2t4ljx.SentChit>) {
      return (data as List)
              .map((e) => deserialize<_im2t4ljx.SentChit>(e))
              .toList()
          as T;
    }
    if (t == List<_izqfsi5q.CircleView>) {
      return (data as List)
              .map((e) => deserialize<_izqfsi5q.CircleView>(e))
              .toList()
          as T;
    }
    if (t == List<_izuj0zi0.HallEvent>) {
      return (data as List)
              .map((e) => deserialize<_izuj0zi0.HallEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_i6g0ilnm.TopicRow>) {
      return (data as List)
              .map((e) => deserialize<_i6g0ilnm.TopicRow>(e))
              .toList()
          as T;
    }
    if (t == List<_ijcl09oj.Plan>) {
      return (data as List).map((e) => deserialize<_ijcl09oj.Plan>(e)).toList()
          as T;
    }
    if (t == List<_ikrjzdrc.ReportRow>) {
      return (data as List)
              .map((e) => deserialize<_ikrjzdrc.ReportRow>(e))
              .toList()
          as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    if (t == List<_itvbmjbm.GiftCode>) {
      return (data as List)
              .map((e) => deserialize<_itvbmjbm.GiftCode>(e))
              .toList()
          as T;
    }
    if (t == List<_ivn0dh4o.LabPlan>) {
      return (data as List)
              .map((e) => deserialize<_ivn0dh4o.LabPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_i6uj90z4.SittingPeek>) {
      return (data as List)
              .map((e) => deserialize<_i6uj90z4.SittingPeek>(e))
              .toList()
          as T;
    }
    if (t == List<_ii60p8rq.WeekPlan>) {
      return (data as List)
              .map((e) => deserialize<_ii60p8rq.WeekPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_iljl3fgj.ProblemView>) {
      return (data as List)
              .map((e) => deserialize<_iljl3fgj.ProblemView>(e))
              .toList()
          as T;
    }
    if (t == List<_itn1ko08.EntryView>) {
      return (data as List)
              .map((e) => deserialize<_itn1ko08.EntryView>(e))
              .toList()
          as T;
    }
    if (t == Map<int, String>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<int>(e['k']),
                deserialize<String>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_isusijdh.ShopItem>) {
      return (data as List)
              .map((e) => deserialize<_isusijdh.ShopItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iksqzib0.Receipt>) {
      return (data as List)
              .map((e) => deserialize<_iksqzib0.Receipt>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iy2n494p.TopicCard>) {
      return (data as List)
              .map((e) => deserialize<_iy2n494p.TopicCard>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ikut2djy.ChitKind => 'ChitKind',
      _ijitp6s4.ChitView => 'ChitView',
      _iho08cn5.CircleSeat => 'CircleSeat',
      _i8l120dv.CircleView => 'CircleView',
      _iwz0zkvg.CostView => 'CostView',
      _imp9ie0f.Debate => 'Debate',
      _io0vojh4.EntryView => 'EntryView',
      _i209fny4.Fix => 'Fix',
      _iukpqi8g.GiftCode => 'GiftCode',
      _icpogrho.GuestView => 'GuestView',
      _iiwufhvk.HallEvent => 'HallEvent',
      _ii1jwgr2.HallPeek => 'HallPeek',
      _i0fq1uk1.HallReport => 'HallReport',
      _ima82y7p.HallSeat => 'HallSeat',
      _iu59noo7.HallStage => 'HallStage',
      _i9bdqnjf.HallView => 'HallView',
      _io63mlyu.Hand => 'Hand',
      _i5psaetr.Hat => 'Hat',
      _i0moiy08.Hold => 'Hold',
      _imhqft9h.LabPlan => 'LabPlan',
      _iniifodp.LineEntry => 'LineEntry',
      _igqc5dwk.Near => 'Near',
      _ijn8fszo.NearCall => 'NearCall',
      _ih56f6nt.NearPerson => 'NearPerson',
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
      _id9g339h.Present => 'Present',
      _ietd2j6o.ProblemView => 'ProblemView',
      _iycfxok2.Receipt => 'Receipt',
      _id1gf86w.Remake => 'Remake',
      _in40g5uj.Remark => 'Remark',
      _i2t8i3ij.Report => 'Report',
      _iy9cpz1d.ReportRow => 'ReportRow',
      _icf1w22n.Rules => 'Rules',
      _i0nmdhhy.SeatView => 'SeatView',
      _im2t4ljx.SentChit => 'SentChit',
      _imoj6rw4.ShopItem => 'ShopItem',
      _ib7m7yf8.Sitting => 'Sitting',
      _iw1yz5wm.SittingPeek => 'SittingPeek',
      _ir7zqxi4.TableEvent => 'TableEvent',
      _itoy2b8q.TableException => 'TableException',
      _ivjrsd6a.TableKind => 'TableKind',
      _isedp8ai.TableView => 'TableView',
      _imigrc6b.TalkStep => 'TalkStep',
      _iow1kl2x.Tonight => 'Tonight',
      _ix72jbte.TopicCard => 'TopicCard',
      _ipi7yegt.TopicRow => 'TopicRow',
      _iktbengr.TopicSize => 'TopicSize',
      _ipm56fv9.TopicState => 'TopicState',
      _i0nsa51h.Turn => 'Turn',
      _i0je6fpj.UsageDay => 'UsageDay',
      _iau63l5f.Verdict => 'Verdict',
      _ijcnuxix.WeekPlan => 'WeekPlan',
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
      case _iho08cn5.CircleSeat():
        return 'CircleSeat';
      case _i8l120dv.CircleView():
        return 'CircleView';
      case _iwz0zkvg.CostView():
        return 'CostView';
      case _imp9ie0f.Debate():
        return 'Debate';
      case _io0vojh4.EntryView():
        return 'EntryView';
      case _i209fny4.Fix():
        return 'Fix';
      case _iukpqi8g.GiftCode():
        return 'GiftCode';
      case _icpogrho.GuestView():
        return 'GuestView';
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
      case _imhqft9h.LabPlan():
        return 'LabPlan';
      case _iniifodp.LineEntry():
        return 'LineEntry';
      case _igqc5dwk.Near():
        return 'Near';
      case _ijn8fszo.NearCall():
        return 'NearCall';
      case _ih56f6nt.NearPerson():
        return 'NearPerson';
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
      case _id9g339h.Present():
        return 'Present';
      case _ietd2j6o.ProblemView():
        return 'ProblemView';
      case _iycfxok2.Receipt():
        return 'Receipt';
      case _id1gf86w.Remake():
        return 'Remake';
      case _in40g5uj.Remark():
        return 'Remark';
      case _i2t8i3ij.Report():
        return 'Report';
      case _iy9cpz1d.ReportRow():
        return 'ReportRow';
      case _icf1w22n.Rules():
        return 'Rules';
      case _i0nmdhhy.SeatView():
        return 'SeatView';
      case _im2t4ljx.SentChit():
        return 'SentChit';
      case _imoj6rw4.ShopItem():
        return 'ShopItem';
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
      case _isedp8ai.TableView():
        return 'TableView';
      case _imigrc6b.TalkStep():
        return 'TalkStep';
      case _iow1kl2x.Tonight():
        return 'Tonight';
      case _ix72jbte.TopicCard():
        return 'TopicCard';
      case _ipi7yegt.TopicRow():
        return 'TopicRow';
      case _iktbengr.TopicSize():
        return 'TopicSize';
      case _ipm56fv9.TopicState():
        return 'TopicState';
      case _i0nsa51h.Turn():
        return 'Turn';
      case _i0je6fpj.UsageDay():
        return 'UsageDay';
      case _iau63l5f.Verdict():
        return 'Verdict';
      case _ijcnuxix.WeekPlan():
        return 'WeekPlan';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
    if (dataClassName == 'CircleSeat') {
      return deserialize<_iho08cn5.CircleSeat>(data['data']);
    }
    if (dataClassName == 'CircleView') {
      return deserialize<_i8l120dv.CircleView>(data['data']);
    }
    if (dataClassName == 'CostView') {
      return deserialize<_iwz0zkvg.CostView>(data['data']);
    }
    if (dataClassName == 'Debate') {
      return deserialize<_imp9ie0f.Debate>(data['data']);
    }
    if (dataClassName == 'EntryView') {
      return deserialize<_io0vojh4.EntryView>(data['data']);
    }
    if (dataClassName == 'Fix') {
      return deserialize<_i209fny4.Fix>(data['data']);
    }
    if (dataClassName == 'GiftCode') {
      return deserialize<_iukpqi8g.GiftCode>(data['data']);
    }
    if (dataClassName == 'GuestView') {
      return deserialize<_icpogrho.GuestView>(data['data']);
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
    if (dataClassName == 'LabPlan') {
      return deserialize<_imhqft9h.LabPlan>(data['data']);
    }
    if (dataClassName == 'LineEntry') {
      return deserialize<_iniifodp.LineEntry>(data['data']);
    }
    if (dataClassName == 'Near') {
      return deserialize<_igqc5dwk.Near>(data['data']);
    }
    if (dataClassName == 'NearCall') {
      return deserialize<_ijn8fszo.NearCall>(data['data']);
    }
    if (dataClassName == 'NearPerson') {
      return deserialize<_ih56f6nt.NearPerson>(data['data']);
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
    if (dataClassName == 'Present') {
      return deserialize<_id9g339h.Present>(data['data']);
    }
    if (dataClassName == 'ProblemView') {
      return deserialize<_ietd2j6o.ProblemView>(data['data']);
    }
    if (dataClassName == 'Receipt') {
      return deserialize<_iycfxok2.Receipt>(data['data']);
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
    if (dataClassName == 'ReportRow') {
      return deserialize<_iy9cpz1d.ReportRow>(data['data']);
    }
    if (dataClassName == 'Rules') {
      return deserialize<_icf1w22n.Rules>(data['data']);
    }
    if (dataClassName == 'SeatView') {
      return deserialize<_i0nmdhhy.SeatView>(data['data']);
    }
    if (dataClassName == 'SentChit') {
      return deserialize<_im2t4ljx.SentChit>(data['data']);
    }
    if (dataClassName == 'ShopItem') {
      return deserialize<_imoj6rw4.ShopItem>(data['data']);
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
    if (dataClassName == 'TableView') {
      return deserialize<_isedp8ai.TableView>(data['data']);
    }
    if (dataClassName == 'TalkStep') {
      return deserialize<_imigrc6b.TalkStep>(data['data']);
    }
    if (dataClassName == 'Tonight') {
      return deserialize<_iow1kl2x.Tonight>(data['data']);
    }
    if (dataClassName == 'TopicCard') {
      return deserialize<_ix72jbte.TopicCard>(data['data']);
    }
    if (dataClassName == 'TopicRow') {
      return deserialize<_ipi7yegt.TopicRow>(data['data']);
    }
    if (dataClassName == 'TopicSize') {
      return deserialize<_iktbengr.TopicSize>(data['data']);
    }
    if (dataClassName == 'TopicState') {
      return deserialize<_ipm56fv9.TopicState>(data['data']);
    }
    if (dataClassName == 'Turn') {
      return deserialize<_i0nsa51h.Turn>(data['data']);
    }
    if (dataClassName == 'UsageDay') {
      return deserialize<_i0je6fpj.UsageDay>(data['data']);
    }
    if (dataClassName == 'Verdict') {
      return deserialize<_iau63l5f.Verdict>(data['data']);
    }
    if (dataClassName == 'WeekPlan') {
      return deserialize<_ijcnuxix.WeekPlan>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('golmez', this);
    _iacc.Protocol().registerHostProtocol('golmez', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }

  /// Maps container types (like [List], [Map], [Set]) containing
  /// [Record]s or non-String-keyed [Map]s to their JSON representation.
  ///
  /// It should not be called for [SerializableModel] types. These
  /// handle the "[Record] in container" mapping internally already.
  ///
  /// It is only supposed to be called from generated protocol code.
  ///
  /// Returns either a `List<dynamic>` (for List, Sets, and Maps with
  /// non-String keys) or a `Map<String, dynamic>` in case the input was
  /// a `Map<String, …>`.
  Object? mapContainerToJson(Object obj) {
    if (obj is! Iterable && obj is! Map) {
      throw ArgumentError.value(
        obj,
        'obj',
        'The object to serialize should be of type List, Map, or Set',
      );
    }

    dynamic mapIfNeeded(Object? obj) {
      return switch (obj) {
        Record record => mapRecordToJson(record),
        Iterable iterable => mapContainerToJson(iterable),
        Map map => mapContainerToJson(map),
        Object? value => value,
      };
    }

    switch (obj) {
      case Map<String, dynamic>():
        return {
          for (var entry in obj.entries) entry.key: mapIfNeeded(entry.value),
        };
      case Map():
        return [
          for (var entry in obj.entries)
            {
              'k': mapIfNeeded(entry.key),
              'v': mapIfNeeded(entry.value),
            },
        ];

      case Iterable():
        return [
          for (var e in obj) mapIfNeeded(e),
        ];
    }

    return obj;
  }
}
