import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'plans.dart';

/// Whether this person has an email here. Guests do not.
final signedInProvider = FutureProvider<bool>((ref) async {
  ref.watch(playerProvider);
  return client.auth.isAuthenticated && await client.emailIdp.hasAccount();
});

String _trouble(Object e) => e is! EmailAccountRequestException
    ? wordsFor(e)
    : switch (e.reason) {
        EmailAccountRequestExceptionReason.expired =>
          'That code is too old. Ask for a new one.',
        EmailAccountRequestExceptionReason.tooManyAttempts =>
          'Too many tries. Wait a little.',
        EmailAccountRequestExceptionReason.policyViolation =>
          'That does not look like an email address.',
        _ => 'That code is not right.',
      };

/// Asked only when somebody wants to keep plans. Joining never needs it.
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _email = TextEditingController();
  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 40,
    back: (p) => p
      ..light(28, 14, 5)
      ..table(28, 54, 12)
      ..slip(25, 53, 7, c050, 10)
      ..slip(31, 56, 7, h100, -9),
    head: const Bar(''),
    children: [
      const Gap(56),
      const Mid('Keep your plans', F.ti, slab: true),
      const Gap(1.5),
      const Mid('Sign in to save what your table makes.', F.bd, w: 600),
      const Gap(3),
      Field(
        _email,
        hint: 'you@example.com',
        max: 200,
        caps: TextCapitalization.none,
        keyboard: TextInputType.emailAddress,
      ),
    ],
    foot: [
      ListenableBuilder(
        listenable: _email,
        builder: (context, _) => Btn(
          'SEND ME A CODE',
          !_email.text.contains('@')
              ? null
              : () async {
                  final email = _email.text.trim();
                  try {
                    final id = await client.emailIdp.startOtpLogin(
                      email: email,
                    );
                    if (context.mounted) await go(context, CodePage(email, id));
                  } on EmailAccountRequestException catch (e) {
                    if (context.mounted) toast(context, _trouble(e));
                  }
                },
        ),
      ),
      Quiet('Later', () => Navigator.of(context).pop()),
    ],
  );
}

class CodePage extends ConsumerStatefulWidget {
  const CodePage(this.email, this.request, {super.key});
  final String email;
  final UuidValue request;
  @override
  ConsumerState<CodePage> createState() => _CodePageState();
}

class _CodePageState extends ConsumerState<CodePage> {
  final _code = TextEditingController();
  late UuidValue _request = widget.request;
  DateTime _sent = DateTime.now();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _open(BuildContext context) async {
    try {
      final ok = await client.emailIdp.verifyOtpLoginCode(
        otpLoginRequestId: _request,
        verificationCode: _code.text.trim(),
      );
      // Asked while this phone is still the guest.
      final guest = ref.read(playerProvider).value == null
          ? null
          : await client.account.carry();
      await client.auth.updateSignedInUser(
        ok.accountExists
            ? await client.emailIdp.finishOtpLogin(otpLoginToken: ok.token)
            : await client.emailIdp.finishOtpRegistration(
                otpLoginToken: ok.token,
              ),
      );
      if (guest != null) await client.account.bring(guest);
    } on EmailAccountRequestException catch (e) {
      if (context.mounted) toast(context, _trouble(e));
      return;
    }
    await ref.read(playerProvider.notifier).refresh();
    ref.invalidate(plansProvider);
    if (!context.mounted) return;
    toast(context, 'Your plans are safe now.');
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('CHECK YOUR MAIL'),
    children: [
      const Gap(4),
      Center(child: Art(24, 28, (p) => p.chai(12, 26, 9, 4))),
      const Gap(2),
      Mid('We sent a code to ${widget.email}', F.bd, w: 600),
      const Gap(4),
      Field(
        _code,
        hint: 'The code',
        max: 12,
        focus: true,
        caps: TextCapitalization.none,
        keyboard: TextInputType.visiblePassword, // letters, no corrections
      ),
      const Gap(4),
      Ticking((context) {
        final wait = 30 - DateTime.now().difference(_sent).inSeconds;
        return wait > 0
            ? Mid('Send again in $wait s', F.sm)
            : Quiet('Send again', () async {
                final id = await client.emailIdp.startOtpLogin(
                  email: widget.email,
                );
                _request = id;
                _sent = DateTime.now();
              });
      }),
    ],
    foot: [
      ListenableBuilder(
        listenable: _code,
        builder: (context, _) => Btn(
          'OPEN',
          _code.text.trim().length < 4 ? null : () => _open(context),
        ),
      ),
    ],
  );
}

/// Taking everything back.
class LeavingPage extends ConsumerWidget {
  const LeavingPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Page56(
    sky: Sky.gloomy,
    floor: 40,
    head: const Bar('LEAVING'),
    children: [
      const Gap(4),
      Center(
        child: Art(
          24,
          30,
          (p) => p.guy(ref.watch(playerProvider).value?.person ?? 1, 12, 29, 8),
        ),
      ),
      const Gap(3),
      const Mid('Leave Golmez for good?', F.ti, slab: true),
      const Gap(3),
      const Line(
        FontAwesomeIcons.user,
        'Your name, email, stars and spoken words are deleted now.',
      ),
      const Line(
        FontAwesomeIcons.diagramProject,
        'Plans stay with the friends who made them. There you become a former '
        'guest.',
      ),
      const Line(FontAwesomeIcons.lock, 'This cannot be undone.'),
    ],
    foot: [
      Btn('STAY', () => Navigator.of(context).pop()),
      Builder(
        builder: (context) => Btn('Delete everything of mine', () async {
          final nav = Navigator.of(context);
          final all = ProviderScope.containerOf(context, listen: false);
          await client.account.delete();
          await client.auth.updateSignedInUser(null);
          all
            ..invalidate(plansProvider)
            ..invalidate(playerProvider);
          nav.popUntil((r) => r.isFirst);
        }, kind: BtnKind.bad),
      ),
    ],
  );
}
