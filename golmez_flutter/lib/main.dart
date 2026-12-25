import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'kit/kit.dart';
import 'screens/arrive.dart';
import 'screens/card.dart';
import 'screens/home.dart';
import 'screens/keepers.dart';
import 'screens/landing.dart';
import 'screens/stage.dart';
import 'table/link.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: GolmezApp()));
}

class GolmezApp extends StatelessWidget {
  const GolmezApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Golmez',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: 'Nunito',
      colorScheme: ColorScheme.fromSeed(seedColor: h400),
      scaffoldBackgroundColor: brand.n900,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: brand.j600,
        selectionColor: h200,
        selectionHandleColor: h600,
      ),
    ),
    // `/screen` is the television, `/t/4827` sits down at a table,
    // `/p/12` is a plan its authors made public, `/keepers` is for the team.
    onGenerateInitialRoutes: (name) => [_route(name)],
    onGenerateRoute: (s) => _route(s.name ?? '/'),
  );

  Route<void> _route(String name) {
    final path = Uri.parse(name).pathSegments;
    final code =
        path.length == 2 &&
            path[0] == 't' &&
            RegExp(r'^\d{4}$').hasMatch(path[1])
        ? path[1]
        : null;
    final planId = path.length == 2 && path[0] == 'p'
        ? int.tryParse(path[1])
        : null;
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: path.firstOrNull == 'screen'
            ? const StagePage()
            : path.firstOrNull == 'keepers'
            ? const KeepersPage()
            : planId != null
            ? PublicPlanPage(planId)
            : Gate(code: code),
      ),
    );
  }
}

/// Splash, then welcome or home.
class Gate extends ConsumerStatefulWidget {
  const Gate({super.key, this.code});
  final String? code;
  @override
  ConsumerState<Gate> createState() => _GateState();
}

class _GateState extends ConsumerState<Gate> {
  bool _sent = false;

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(playerProvider);
    if (me.hasError && !me.hasValue) {
      return Page56(
        sky: Sky.gloomy,
        floor: 40,
        children: const [
          Gap(40),
          Mid('The sky clouded over', F.ti, slab: true),
          Gap(2),
          Mid('We cannot reach the terrace right now.', F.bd, w: 700),
        ],
        foot: [Btn('TRY AGAIN', () => ref.invalidate(playerProvider))],
      );
    }
    if (!me.hasValue) return const Splash();
    if (me.value == null) {
      // A wide browser window is somebody looking at the website.
      final size = MediaQuery.sizeOf(context);
      return kIsWeb && size.width >= 800 && size.width > size.height
          ? LandingPage(code: widget.code)
          : Welcome(code: widget.code);
    }
    if (widget.code != null && !_sent) {
      _sent = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) go(context, JoinPage(code: widget.code));
      });
    }
    return const HomePage();
  }
}
