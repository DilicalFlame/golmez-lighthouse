import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'kept.dart';

const _me = {'localhost', '127.0.0.1'};

/// The server, from the assets/config.json file. While the app is being built
/// that is this computer; a phone that opened the page over Wi-Fi has to call
/// the computer it got the page from, and not itself.
Future<String> serverUrl() async {
  final url = Uri.parse(await getServerUrl()), here = Uri.base.host;
  return kIsWeb && _me.contains(url.host) && !_me.contains(here)
      ? url.replace(host: here).toString()
      : url.toString();
}

/// This computer's address on the Wi-Fi, while the app is being built.
/// "localhost" means nothing to a phone that scans a code.
String? door;

/// Where the game lives online.
const site = 'golmez.serverpod.space';

/// The link that puts somebody at a table.
String joinLink(String code) {
  final base = Uri.base;
  final at = !base.scheme.startsWith('http')
      ? 'https://$site'
      : door != null && _me.contains(base.host)
      ? base.replace(host: door!).origin
      : base.origin;
  return '$at/#/t/$code';
}

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
/// In a larger app, you may want to use the dependency injection of your choice
/// instead of using a global client object. This is just a simple example.
late final Client client;

/// Done when an earlier sign-in, if any, has been read back.
late final Future<void> clientReady;

Future<void> initializeClient() async {
  // While building, `/?player=2` is another person in another tab.
  final who = kDebugMode ? Uri.base.queryParameters['player'] : null;
  final key = who == null ? null : 'golmez_player_$who';
  final plain = plainStorage();
  client = Client(await serverUrl())
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager(
      storage: plain == null
          ? SecureClientAuthSuccessStorage(authSuccessStorageKey: key)
          : KeyValueClientAuthSuccessStorage(
              keyValueStorage: plain,
              authSuccessStorageKey: key,
            ),
    );
  clientReady = client.auth.initialize();
  unawaited(clientReady);
}
