import 'package:serverpod_auth_idp_server/providers/anonymous.dart';

/// Guests hold a real identity, so every other endpoint can require a login.
class AnonymousIdpEndpoint extends AnonymousIdpBaseEndpoint {}
