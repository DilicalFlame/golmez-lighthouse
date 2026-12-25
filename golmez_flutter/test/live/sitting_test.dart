// The real app against the running server: Riya uses the screens, Kabir plays
// through the client. One whole demo sitting, about two minutes, one reading
// by the owl. Off unless asked for:
//   GOLMEZ_LIVE=1 flutter test test/live/sitting_test.dart
// Against the server online: add GOLMEZ_URL=https://golmez.api.serverpod.space/
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golmez/client.dart' as app;
import 'package:golmez/kit/kit.dart';
import 'package:golmez/main.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

class _Memory implements ClientAuthSuccessStorage {
  AuthSuccess? _data;
  @override
  Future<AuthSuccess?> get() async => _data;
  @override
  Future<void> set(AuthSuccess? data) async => _data = data;
}

Client _client() =>
    Client(Platform.environment['GOLMEZ_URL'] ?? 'http://localhost:8080/')
      ..authSessionManager = FlutterAuthSessionManager(storage: _Memory());

void main() {
  LiveTestWidgetsFlutterBinding.ensureInitialized().framePolicy =
      LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets(
    'a whole sitting through the screens',
    (t) async {
      HttpOverrides.global = null;
      t.view
        ..physicalSize = const Size(390, 844)
        ..devicePixelRatio = 1;
      addTearDown(t.view.reset);
      for (final (family, file) in const [
        ('Nunito', 'Nunito.ttf'),
        ('AlfaSlabOne', 'AlfaSlabOne-Regular.ttf'),
      ]) {
        await (FontLoader(
          family,
        )..addFont(rootBundle.load('assets/fonts/$file'))).load();
      }
      await (FontLoader(
            'packages/font_awesome_flutter/FontAwesomeSolid',
          )..addFont(
            rootBundle.load(
              'packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf',
            ),
          ))
          .load();
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.llfbandit.record/messages'),
        (call) async => call.method == 'hasPermission' ? false : null,
      );
      app.client = _client();
      app.clientReady = app.client.auth.initialize();
      final key = GlobalKey();
      var shots = 0;
      Future<void> shot(String name) async {
        final dir = Platform.environment['GOLMEZ_SHOTS'];
        if (dir == null) return;
        final box =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final png = await (await box.toImage()).toByteData(
          format: ui.ImageByteFormat.png,
        );
        File(
          '$dir/live-${'${++shots}'.padLeft(2, '0')}-$name.png',
        ).writeAsBytesSync(png!.buffer.asUint8List());
      }

      Future<void> see(String text, {int seconds = 20}) async {
        final end = DateTime.now().add(Duration(seconds: seconds));
        while (find.textContaining(text).evaluate().isEmpty) {
          if (DateTime.now().isAfter(end)) {
            await shot('failed');
            final all = find
                .byType(Text)
                .evaluate()
                .map((e) => (e.widget as Text).data)
                .toSet();
            fail('never saw "$text", only $all');
          }
          await t.pump(const Duration(milliseconds: 100));
        }
        await t.pump(const Duration(milliseconds: 500));
        await shot(text.replaceAll(RegExp('[^A-Za-z]'), ''));
      }

      Future<void> tap(String text, {int seconds = 20}) async {
        await see(text, seconds: seconds);
        // A button far from its server is grey for a while.
        final end = DateTime.now().add(Duration(seconds: seconds));
        bool grey() => find
            .ancestor(
              of: find.textContaining(text).last,
              matching: find.byType(Btn),
            )
            .evaluate()
            .any((e) => (e.widget as Btn).onTap == null);
        while (grey() && DateTime.now().isBefore(end)) {
          await t.pump(const Duration(milliseconds: 100));
        }
        await t.ensureVisible(find.textContaining(text).last);
        await t.pump(const Duration(milliseconds: 100));
        await t.tap(find.textContaining(text).last);
        await t.pump(const Duration(milliseconds: 300));
      }

      await t.pumpWidget(
        RepaintBoundary(
          key: key,
          child: const ProviderScope(child: GolmezApp()),
        ),
      );
      await tap('Start a table');
      await t.enterText(find.byType(EditableText), 'Riya');
      await tap('I am 18');
      await tap('SIT DOWN');
      await tap('NEXT'); // the kind
      await tap('Demo');
      await tap('NEXT');
      await tap('CHOOSE A TOPIC');
      await tap('SPIN FOR US');
      await tap('TAKE THIS ONE');
      await see('WAITING FOR A FRIEND');

      // Kabir sits down.
      final code = find
          .byType(Text)
          .evaluate()
          .map((e) => (e.widget as Text).data ?? '')
          .firstWhere((s) => s.startsWith('TABLE '))
          .split(' ')
          .last;
      final kabir = _client();
      await kabir.auth.initialize();
      await kabir.auth.updateSignedInUser(await kabir.anonymousIdp.login());
      await kabir.account.guest('Kabir', 3, true);
      var his = await kabir.sitting.join(code);
      final id = his.sittingId;
      final errors = <Object>[];
      final poured = <int>{};
      final watch = kabir.sitting.watch(id).listen((e) async {
        if (e.view == null) return;
        final v = his = e.view!;
        try {
          final turn = v.turn;
          if (v.step == TalkStep.pouring &&
              turn != null &&
              turn.playerId != v.meId &&
              poured.add(turn.id)) {
            await kabir.talk.pour(id, turn.id, 4);
          }
        } catch (e) {
          errors.add(e);
        }
      });

      await tap('START WITH 2');
      await tap('I AM READY');
      await kabir.sitting.ready(id, true);
      await tap('I WANT TO SPEAK');
      await see('I AM DONE');
      await tap('I AM DONE');
      await see('NAME YOUR CHIT');
      await t.enterText(
        find.byType(EditableText),
        'Trade two bananas for one hour with the cat',
      );
      await tap('PUT IT ON THE TABLE');
      await see('person poured');
      await kabir.talk.type(
        id,
        ChitKind.idea,
        'Kabir brings the bananas every evening',
        his.chits.last.id,
      );
      await tap('Boiling');
      await tap('POUR');
      await see('What shall we make?', seconds: 90);
      await tap('Flowchart');
      await kabir.plan.chooseShape(id, PlanShape.flowchart);
      await see('READ IT TOGETHER');
      await tap('Trade two bananas');
      await t.tap(find.bySemanticsLabel('Add a box'));
      await t.pump(const Duration(milliseconds: 500));
      await t.enterText(
        find.byType(EditableText),
        'Ask the monkey what he likes',
      );
      await tap('PLACE IT');
      await see('Ask the monkey');
      await kabir.plan.put(
        id,
        PlanPiece(
          kind: PieceKind.end,
          text: 'Kabir swaps bananas for the cat',
          x: 50,
          y: 60,
        ),
      );
      await see('Kabir swaps');
      await tap('READ IT TOGETHER');
      await kabir.sitting.ready(id, true);
      await see('SEAL IT');
      unawaited(kabir.plan.seal(id, true, null));
      await tap('SEAL IT');
      await tap('WHY ', seconds: 60);
      await tap('SHOW ME WHERE');
      await tap('ONE LAST THING');
      await tap('WHO SHONE');
      await tap('MY POINTS');
      await tap('EVERYONE');
      await tap('SEE THE PLAN');
      await tap('ONE MORE?');
      await tap('GOOD NIGHT');
      await tap('Plans');
      await see('Flowchart');
      expect(errors, isEmpty);
      await watch.cancel();
      await kabir.sitting.leave(id);
      kabir.close();
    },
    skip: !Platform.environment.containsKey('GOLMEZ_LIVE'),
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
