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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:golmez_client/src/protocol/chit_kind.dart' as _ik7027s6;
import 'package:golmez_client/src/protocol/circle_view.dart' as _izqfsi5q;
import 'package:golmez_client/src/protocol/cost_view.dart' as _in8bbiua;
import 'package:golmez_client/src/protocol/entry_view.dart' as _itn1ko08;
import 'package:golmez_client/src/protocol/gift_code.dart' as _itvbmjbm;
import 'package:golmez_client/src/protocol/hall_event.dart' as _izuj0zi0;
import 'package:golmez_client/src/protocol/hall_report.dart' as _iml6pjw1;
import 'package:golmez_client/src/protocol/hall_view.dart' as _i9krs6p8;
import 'package:golmez_client/src/protocol/lab_plan.dart' as _ivn0dh4o;
import 'package:golmez_client/src/protocol/near.dart' as _ikzm4omc;
import 'package:golmez_client/src/protocol/news.dart' as _iriq50wm;
import 'package:golmez_client/src/protocol/pace.dart' as _i6nzy8l0;
import 'package:golmez_client/src/protocol/pair_code.dart' as _ibskv0ct;
import 'package:golmez_client/src/protocol/plan.dart' as _ijcl09oj;
import 'package:golmez_client/src/protocol/plan_piece.dart' as _ik44zdnt;
import 'package:golmez_client/src/protocol/plan_shape.dart' as _igznmu2l;
import 'package:golmez_client/src/protocol/player.dart' as _iv7a0s3c;
import 'package:golmez_client/src/protocol/present.dart' as _i8v51m2e;
import 'package:golmez_client/src/protocol/problem_view.dart' as _iljl3fgj;
import 'package:golmez_client/src/protocol/receipt.dart' as _iksqzib0;
import 'package:golmez_client/src/protocol/report_row.dart' as _ikrjzdrc;
import 'package:golmez_client/src/protocol/rules.dart' as _i14v6ijc;
import 'package:golmez_client/src/protocol/shop_item.dart' as _isusijdh;
import 'package:golmez_client/src/protocol/sitting_peek.dart' as _i6uj90z4;
import 'package:golmez_client/src/protocol/table_event.dart' as _icglesgz;
import 'package:golmez_client/src/protocol/table_view.dart' as _iydts0rs;
import 'package:golmez_client/src/protocol/tonight.dart' as _iy1yh3kd;
import 'package:golmez_client/src/protocol/topic_card.dart' as _iy2n494p;
import 'package:golmez_client/src/protocol/topic_row.dart' as _i6g0ilnm;
import 'package:golmez_client/src/protocol/topic_size.dart' as _iw9zr0wz;
import 'package:golmez_client/src/protocol/topic_state.dart' as _ix4kaouu;
import 'package:golmez_client/src/protocol/week_plan.dart' as _ii60p8rq;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Guests hold a real identity, so every other endpoint can require a login.
/// {@category Endpoint}
class EndpointAnonymousIdp extends _iaic.EndpointAnonymousIdpBase {
  EndpointAnonymousIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'anonymousIdp';

  /// Creates a new anonymous account and returns its session.
  ///
  /// Invokes the [AnonymousIdp.beforeAnonymousAccount] callback if configured,
  /// which may prevent account creation if the endpoint is protected.
  @override
  _ida.Future<_iacc.AuthSuccess> login({String? token}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'anonymousIdp',
        'login',
        {'token': token},
      );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Guests and the player. Guests sign in anonymously first.
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// Creates or changes how others see you.
  _ida.Future<_iv7a0s3c.Player> guest(
    String nickname,
    int person,
    bool adult,
  ) => caller.callServerEndpoint<_iv7a0s3c.Player>(
    'account',
    'guest',
    {
      'nickname': nickname,
      'person': person,
      'adult': adult,
    },
  );

  /// How the app looks and listens for this person.
  _ida.Future<_iv7a0s3c.Player> settings({
    int? textSize,
    bool? calm,
    bool? captions,
    bool? alwaysType,
    bool? keepWords,
    bool? nearby,
    bool? hideShop,
    String? owlLanguage,
  }) => caller.callServerEndpoint<_iv7a0s3c.Player>(
    'account',
    'settings',
    {
      'textSize': textSize,
      'calm': calm,
      'captions': captions,
      'alwaysType': alwaysType,
      'keepWords': keepWords,
      'nearby': nearby,
      'hideShop': hideShop,
      'owlLanguage': owlLanguage,
    },
  );

  /// Everything we keep about the caller, as text they can save. Other
  /// people's words are theirs and stay out.
  _ida.Future<String> export() => caller.callServerEndpoint<String>(
    'account',
    'export',
    {},
  );

  /// The keepers' warning has been read.
  _ida.Future<_iv7a0s3c.Player> heardWarning() =>
      caller.callServerEndpoint<_iv7a0s3c.Player>(
        'account',
        'heardWarning',
        {},
      );

  /// Null until a seat has been picked.
  _ida.Future<_iv7a0s3c.Player?> me() =>
      caller.callServerEndpoint<_iv7a0s3c.Player?>(
        'account',
        'me',
        {},
      );

  /// Before signing in: a secret that lets the account take this guest over.
  _ida.Future<String> carry() => caller.callServerEndpoint<String>(
    'account',
    'carry',
    {},
  );

  /// After signing in: the guest becomes this account, plans and stars too.
  _ida.Future<_iv7a0s3c.Player> bring(String secret) =>
      caller.callServerEndpoint<_iv7a0s3c.Player>(
        'account',
        'bring',
        {'secret': secret},
      );

  /// Takes this person out of everything. Plans stay with the others at the
  /// table, where the name becomes a former guest.
  _ida.Future<void> delete() => caller.callServerEndpoint<void>(
    'account',
    'delete',
    {},
  );
}

/// Standing groups: the same friends, a topic every week and a shelf.
/// {@category Endpoint}
class EndpointCircle extends _isc.EndpointRef {
  EndpointCircle(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'circle';

  _ida.Future<List<_izqfsi5q.CircleView>> mine() =>
      caller.callServerEndpoint<List<_izqfsi5q.CircleView>>(
        'circle',
        'mine',
        {},
      );

  _ida.Future<_izqfsi5q.CircleView> create(String name) =>
      caller.callServerEndpoint<_izqfsi5q.CircleView>(
        'circle',
        'create',
        {'name': name},
      );

  _ida.Future<_izqfsi5q.CircleView> join(String code) =>
      caller.callServerEndpoint<_izqfsi5q.CircleView>(
        'circle',
        'join',
        {'code': code},
      );

  /// The last one out closes the circle.
  _ida.Future<void> leave(int circleId) => caller.callServerEndpoint<void>(
    'circle',
    'leave',
    {'circleId': circleId},
  );

  /// Tells a circle that this table has free chairs.
  _ida.Future<void> call(
    int circleId,
    int sittingId,
  ) => caller.callServerEndpoint<void>(
    'circle',
    'call',
    {
      'circleId': circleId,
      'sittingId': sittingId,
    },
  );

  /// What the terrace shows first: open tables, then remade plans.
  _ida.Future<_iriq50wm.News> news() =>
      caller.callServerEndpoint<_iriq50wm.News>(
        'circle',
        'news',
        {},
      );
}

/// Several tables with one topic, for a class, a college or a team.
/// Anyone may plan a hall. Seating more than eight people takes an open house
/// or a group day while the keepers have prices switched on.
/// {@category Endpoint}
class EndpointHall extends _isc.EndpointRef {
  EndpointHall(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'hall';

  /// Now, or with [startsAt] on another day. The code works from the start.
  _ida.Future<_i9krs6p8.HallView> open(
    String topic,
    _i6nzy8l0.Pace pace,
    DateTime? startsAt,
    int? expected,
  ) => caller.callServerEndpoint<_i9krs6p8.HallView>(
    'hall',
    'open',
    {
      'topic': topic,
      'pace': pace,
      'startsAt': startsAt,
      'expected': expected,
    },
  );

  _ida.Future<_i9krs6p8.HallView> join(int hallId) =>
      caller.callServerEndpoint<_i9krs6p8.HallView>(
        'hall',
        'join',
        {'hallId': hallId},
      );

  _ida.Future<void> leave(int hallId) => caller.callServerEndpoint<void>(
    'hall',
    'leave',
    {'hallId': hallId},
  );

  _ida.Stream<_i9krs6p8.HallView> watch(int hallId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i9krs6p8.HallView>,
        _i9krs6p8.HallView
      >(
        'hall',
        'watch',
        {'hallId': hallId},
        {},
      );

  /// "I am here": the sitting at my table.
  _ida.Future<int> sit(int hallId) => caller.callServerEndpoint<int>(
    'hall',
    'sit',
    {'hallId': hallId},
  );

  /// Chai for another table's plan, 1 to 5.
  _ida.Future<void> pour(
    int hallId,
    int table,
    int value,
  ) => caller.callServerEndpoint<void>(
    'hall',
    'pour',
    {
      'hallId': hallId,
      'table': table,
      'value': value,
    },
  );

  _ida.Future<void> seatEveryone(int hallId) => caller.callServerEndpoint<void>(
    'hall',
    'seatEveryone',
    {'hallId': hallId},
  );

  _ida.Future<void> message(
    int hallId,
    String text,
  ) => caller.callServerEndpoint<void>(
    'hall',
    'message',
    {
      'hallId': hallId,
      'text': text,
    },
  );

  /// How many tables got the minute. Without [table], all that can use it.
  _ida.Future<int> addMinute(
    int hallId,
    int? table,
  ) => caller.callServerEndpoint<int>(
    'hall',
    'addMinute',
    {
      'hallId': hallId,
      'table': table,
    },
  );

  _ida.Future<void> swap(int hallId) => caller.callServerEndpoint<void>(
    'hall',
    'swap',
    {'hallId': hallId},
  );

  _ida.Future<void> next(int hallId) => caller.callServerEndpoint<void>(
    'hall',
    'next',
    {'hallId': hallId},
  );

  _ida.Future<_iml6pjw1.HallReport> report(int hallId) =>
      caller.callServerEndpoint<_iml6pjw1.HallReport>(
        'hall',
        'report',
        {'hallId': hallId},
      );

  _ida.Future<List<_izuj0zi0.HallEvent>> events() =>
      caller.callServerEndpoint<List<_izuj0zi0.HallEvent>>(
        'hall',
        'events',
        {},
      );

  /// A planned hall that will not happen.
  _ida.Future<void> cancel(int hallId) => caller.callServerEndpoint<void>(
    'hall',
    'cancel',
    {'hallId': hallId},
  );
}

/// For the team that runs Golmez. Every call checks the keepers' list here, on
/// the server; the app only asks.
/// {@category Endpoint}
class EndpointKeeper extends _isc.EndpointRef {
  EndpointKeeper(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'keeper';

  _ida.Future<bool> am() => caller.callServerEndpoint<bool>(
    'keeper',
    'am',
    {},
  );

  /// The team's own code, kept with the server's other secrets as
  /// `keeperCode`. Without one nobody can become a keeper.
  _ida.Future<void> enter(String code) => caller.callServerEndpoint<void>(
    'keeper',
    'enter',
    {'code': code},
  );

  _ida.Future<_iy1yh3kd.Tonight> tonight() =>
      caller.callServerEndpoint<_iy1yh3kd.Tonight>(
        'keeper',
        'tonight',
        {},
      );

  /// All of them: the ones needing a keeper first, then the most skipped.
  _ida.Future<List<_i6g0ilnm.TopicRow>> topics() =>
      caller.callServerEndpoint<List<_i6g0ilnm.TopicRow>>(
        'keeper',
        'topics',
        {},
      );

  /// Adds a topic, takes one back or puts it live. A World topic waits until
  /// two keepers have agreed to it.
  _ida.Future<_i6g0ilnm.TopicRow> saveTopic(
    _iy2n494p.TopicCard card,
    _ix4kaouu.TopicState state,
  ) => caller.callServerEndpoint<_i6g0ilnm.TopicRow>(
    'keeper',
    'saveTopic',
    {
      'card': card,
      'state': state,
    },
  );

  /// World plans all their authors want to show. Somebody reads them first.
  _ida.Future<List<_ijcl09oj.Plan>> plansWaiting() =>
      caller.callServerEndpoint<List<_ijcl09oj.Plan>>(
        'keeper',
        'plansWaiting',
        {},
      );

  _ida.Future<void> clearPlan(
    int planId,
    bool yes,
  ) => caller.callServerEndpoint<void>(
    'keeper',
    'clearPlan',
    {
      'planId': planId,
      'yes': yes,
    },
  );

  /// Without names, the worst first and then the oldest.
  _ida.Future<List<_ikrjzdrc.ReportRow>> reports() =>
      caller.callServerEndpoint<List<_ikrjzdrc.ReportRow>>(
        'keeper',
        'reports',
        {},
      );

  /// The names, for a keeper who says why. The reason is kept.
  _ida.Future<String> who(
    int reportId,
    String reason,
  ) => caller.callServerEndpoint<String>(
    'keeper',
    'who',
    {
      'reportId': reportId,
      'reason': reason,
    },
  );

  /// `none`, `warn`, `rest` for seven days, or `close`, which takes a second
  /// keeper. True when the report is finished.
  _ida.Future<bool> decide(
    int reportId,
    String action,
  ) => caller.callServerEndpoint<bool>(
    'keeper',
    'decide',
    {
      'reportId': reportId,
      'action': action,
    },
  );

  /// The last thirty days, the newest first.
  _ida.Future<_in8bbiua.CostView> costs() =>
      caller.callServerEndpoint<_in8bbiua.CostView>(
        'keeper',
        'costs',
        {},
      );

  _ida.Future<void> setLimit(int rupees) => caller.callServerEndpoint<void>(
    'keeper',
    'setLimit',
    {'rupees': rupees},
  );

  _ida.Future<Map<String, bool>> switches() =>
      caller.callServerEndpoint<Map<String, bool>>(
        'keeper',
        'switches',
        {},
      );

  _ida.Future<void> setSwitch(
    String key,
    bool on,
  ) => caller.callServerEndpoint<void>(
    'keeper',
    'setSwitch',
    {
      'key': key,
      'on': on,
    },
  );

  _ida.Future<List<_itvbmjbm.GiftCode>> gifts() =>
      caller.callServerEndpoint<List<_itvbmjbm.GiftCode>>(
        'keeper',
        'gifts',
        {},
      );

  /// A code that opens [sku] for the first [people] who type it.
  _ida.Future<_itvbmjbm.GiftCode> makeGift(
    String sku,
    int people,
  ) => caller.callServerEndpoint<_itvbmjbm.GiftCode>(
    'keeper',
    'makeGift',
    {
      'sku': sku,
      'people': people,
    },
  );

  /// Plans their authors have made public, to mark and compare with the owl.
  _ida.Future<List<_ivn0dh4o.LabPlan>> lab() =>
      caller.callServerEndpoint<List<_ivn0dh4o.LabPlan>>(
        'keeper',
        'lab',
        {},
      );

  _ida.Future<void> mark(
    int planId,
    int score,
  ) => caller.callServerEndpoint<void>(
    'keeper',
    'mark',
    {
      'planId': planId,
      'score': score,
    },
  );

  /// The owl reads a plan once more. The plan keeps its first score.
  _ida.Future<int> readAgain(int planId) => caller.callServerEndpoint<int>(
    'keeper',
    'readAgain',
    {'planId': planId},
  );
}

/// Finds the people and the tables on the same Wi-Fi, without a code.
/// {@category Endpoint}
class EndpointNearby extends _isc.EndpointRef {
  EndpointNearby(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'nearby';

  _ida.Stream<_ikzm4omc.Near> watch() => caller
      .callStreamingServerEndpoint<_ida.Stream<_ikzm4omc.Near>, _ikzm4omc.Near>(
        'nearby',
        'watch',
        {},
        {},
      );

  _ida.Future<void> call(int playerId) => caller.callServerEndpoint<void>(
    'nearby',
    'call',
    {'playerId': playerId},
  );
}

/// Tables for anyone, and tables with an audience.
/// {@category Endpoint}
class EndpointOpen extends _isc.EndpointRef {
  EndpointOpen(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'open';

  _ida.Future<bool> allowed() => caller.callServerEndpoint<bool>(
    'open',
    'allowed',
    {},
  );

  _ida.Future<List<_i6uj90z4.SittingPeek>> tables() =>
      caller.callServerEndpoint<List<_i6uj90z4.SittingPeek>>(
        'open',
        'tables',
        {},
      );

  /// Takes a chair, or the waiting chair while the others are talking.
  _ida.Future<_iydts0rs.TableView> sit(int sittingId) =>
      caller.callServerEndpoint<_iydts0rs.TableView>(
        'open',
        'sit',
        {'sittingId': sittingId},
      );

  _ida.Future<void> askChair(
    int sittingId,
    String why,
  ) => caller.callServerEndpoint<void>(
    'open',
    'askChair',
    {
      'sittingId': sittingId,
      'why': why,
    },
  );

  _ida.Future<void> send(
    int sittingId,
    String text,
  ) => caller.callServerEndpoint<void>(
    'open',
    'send',
    {
      'sittingId': sittingId,
      'text': text,
    },
  );

  /// Puts a chit from the audience on the table, or throws it away.
  _ida.Future<void> take(
    int sittingId,
    int id,
    bool yes,
  ) => caller.callServerEndpoint<void>(
    'open',
    'take',
    {
      'sittingId': sittingId,
      'id': id,
      'yes': yes,
    },
  );

  _ida.Future<void> giveChair(
    int sittingId,
    int playerId,
  ) => caller.callServerEndpoint<void>(
    'open',
    'giveChair',
    {
      'sittingId': sittingId,
      'playerId': playerId,
    },
  );

  /// Ends somebody's turn and takes them out of the line.
  _ida.Future<void> hush(
    int sittingId,
    int playerId,
  ) => caller.callServerEndpoint<void>(
    'open',
    'hush',
    {
      'sittingId': sittingId,
      'playerId': playerId,
    },
  );

  _ida.Future<void> removeChit(
    int sittingId,
    int chitId,
  ) => caller.callServerEndpoint<void>(
    'open',
    'removeChit',
    {
      'sittingId': sittingId,
      'chitId': chitId,
    },
  );
}

/// Choosing, making and sealing, and the shelf of finished plans.
/// {@category Endpoint}
class EndpointPlan extends _isc.EndpointRef {
  EndpointPlan(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'plan';

  _ida.Future<void> keep(
    int sittingId,
    List<int> chitIds,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'keep',
    {
      'sittingId': sittingId,
      'chitIds': chitIds,
    },
  );

  _ida.Future<void> chooseShape(
    int sittingId,
    _igznmu2l.PlanShape shape,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'chooseShape',
    {
      'sittingId': sittingId,
      'shape': shape,
    },
  );

  _ida.Future<void> fetch(
    int sittingId,
    int chitId,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'fetch',
    {
      'sittingId': sittingId,
      'chitId': chitId,
    },
  );

  _ida.Future<void> hold(
    int sittingId,
    int pieceId,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'hold',
    {
      'sittingId': sittingId,
      'pieceId': pieceId,
    },
  );

  _ida.Future<void> release(
    int sittingId,
    int pieceId,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'release',
    {
      'sittingId': sittingId,
      'pieceId': pieceId,
    },
  );

  /// Live positions. Never stored.
  _ida.Future<void> move(
    int sittingId,
    int? pieceId,
    double x,
    double y,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'move',
    {
      'sittingId': sittingId,
      'pieceId': pieceId,
      'x': x,
      'y': y,
    },
  );

  _ida.Future<_ik44zdnt.PlanPiece> put(
    int sittingId,
    _ik44zdnt.PlanPiece piece,
  ) => caller.callServerEndpoint<_ik44zdnt.PlanPiece>(
    'plan',
    'put',
    {
      'sittingId': sittingId,
      'piece': piece,
    },
  );

  _ida.Future<void> remove(
    int sittingId,
    int pieceId,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'remove',
    {
      'sittingId': sittingId,
      'pieceId': pieceId,
    },
  );

  _ida.Future<void> undo(int sittingId) => caller.callServerEndpoint<void>(
    'plan',
    'undo',
    {'sittingId': sittingId},
  );

  _ida.Future<void> seal(
    int sittingId,
    bool yes,
    String? reason,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'seal',
    {
      'sittingId': sittingId,
      'yes': yes,
      'reason': reason,
    },
  );

  _ida.Future<void> pourOwn(
    int sittingId,
    int value,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'pourOwn',
    {
      'sittingId': sittingId,
      'value': value,
    },
  );

  _ida.Future<List<_ijcl09oj.Plan>> mine() =>
      caller.callServerEndpoint<List<_ijcl09oj.Plan>>(
        'plan',
        'mine',
        {},
      );

  _ida.Future<_ijcl09oj.Plan> get(int planId) =>
      caller.callServerEndpoint<_ijcl09oj.Plan>(
        'plan',
        'get',
        {'planId': planId},
      );

  /// Opens a Fixer Table around a finished plan: your own, or a public one.
  _ida.Future<_iydts0rs.TableView> remake(
    int planId,
    _i6nzy8l0.Pace pace,
  ) => caller.callServerEndpoint<_iydts0rs.TableView>(
    'plan',
    'remake',
    {
      'planId': planId,
      'pace': pace,
    },
  );

  /// One of the authors says yes, or takes it back. It is public only while
  /// every one of them says yes.
  _ida.Future<_ijcl09oj.Plan> show(
    int planId,
    bool yes,
    bool hideNames,
  ) => caller.callServerEndpoint<_ijcl09oj.Plan>(
    'plan',
    'show',
    {
      'planId': planId,
      'yes': yes,
      'hideNames': hideNames,
    },
  );

  /// Chai for a public plan, 1 to 5. Nobody pours for their own.
  _ida.Future<void> pourPublic(
    int planId,
    int value,
  ) => caller.callServerEndpoint<void>(
    'plan',
    'pourPublic',
    {
      'planId': planId,
      'value': value,
    },
  );

  /// Public plans of the last seven days, the warmest first. The owl only
  /// opens the gate at 70.
  _ida.Future<List<_ii60p8rq.WeekPlan>> week() =>
      caller.callServerEndpoint<List<_ii60p8rq.WeekPlan>>(
        'plan',
        'week',
        {},
      );

  /// The fourth star is given by life, a week later.
  _ida.Future<_ijcl09oj.Plan> worked(
    int planId,
    String answer,
  ) => caller.callServerEndpoint<_ijcl09oj.Plan>(
    'plan',
    'worked',
    {
      'planId': planId,
      'answer': answer,
    },
  );
}

/// Real problems from outside. The owl only sorts; three named people decide.
/// {@category Endpoint}
class EndpointProblem extends _isc.EndpointRef {
  EndpointProblem(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'problem';

  _ida.Future<List<_iljl3fgj.ProblemView>> list() =>
      caller.callServerEndpoint<List<_iljl3fgj.ProblemView>>(
        'problem',
        'list',
        {},
      );

  /// One author says yes, or takes it back. It goes when all of them have.
  _ida.Future<_iljl3fgj.ProblemView> enter(
    int problemId,
    int planId,
    bool yes,
  ) => caller.callServerEndpoint<_iljl3fgj.ProblemView>(
    'problem',
    'enter',
    {
      'problemId': problemId,
      'planId': planId,
      'yes': yes,
    },
  );

  _ida.Future<void> post(
    String title,
    String by,
    String prize,
    DateTime closesAt,
  ) => caller.callServerEndpoint<void>(
    'problem',
    'post',
    {
      'title': title,
      'by': by,
      'prize': prize,
      'closesAt': closesAt,
    },
  );

  /// Plans that were sent, the owl's favourites first. Without names.
  _ida.Future<List<_itn1ko08.EntryView>> entries(int problemId) =>
      caller.callServerEndpoint<List<_itn1ko08.EntryView>>(
        'problem',
        'entries',
        {'problemId': problemId},
      );

  /// One vote each, with a reason everyone will read. Three for the same plan
  /// decide it.
  _ida.Future<bool> decide(
    int problemId,
    int entryId,
    String reason,
  ) => caller.callServerEndpoint<bool>(
    'problem',
    'decide',
    {
      'problemId': problemId,
      'entryId': entryId,
      'reason': reason,
    },
  );
}

/// What anybody may see without signing in.
/// {@category Endpoint}
class EndpointPublic extends _isc.EndpointRef {
  EndpointPublic(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'public';

  /// A plan every author agreed to show. No talk, no points and, unless they
  /// all wanted it, no names.
  _ida.Future<_ijcl09oj.Plan> plan(int planId) =>
      caller.callServerEndpoint<_ijcl09oj.Plan>(
        'public',
        'plan',
        {'planId': planId},
      );
}

/// Care. A person reads reports within a day.
/// {@category Endpoint}
class EndpointSafety extends _isc.EndpointRef {
  EndpointSafety(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'safety';

  /// Never seated together again.
  _ida.Future<void> block(int playerId) => caller.callServerEndpoint<void>(
    'safety',
    'block',
    {'playerId': playerId},
  );

  /// Everyone this person has blocked, to change their mind.
  _ida.Future<Map<int, String>> blocked() =>
      caller.callServerEndpoint<Map<int, String>>(
        'safety',
        'blocked',
        {},
      );

  _ida.Future<void> unblock(int playerId) => caller.callServerEndpoint<void>(
    'safety',
    'unblock',
    {'playerId': playerId},
  );

  _ida.Future<void> report(
    int sittingId,
    int? targetId,
    String reason,
    String? note,
  ) => caller.callServerEndpoint<void>(
    'safety',
    'report',
    {
      'sittingId': sittingId,
      'targetId': targetId,
      'reason': reason,
      'note': note,
    },
  );
}

/// The big screen. It has no buttons and receives public things only.
/// {@category Endpoint}
class EndpointScreen extends _isc.EndpointRef {
  EndpointScreen(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'screen';

  /// Four characters, good for ten minutes and used once.
  _ida.Future<_ibskv0ct.PairCode> pair() =>
      caller.callServerEndpoint<_ibskv0ct.PairCode>(
        'screen',
        'pair',
        {},
      );

  /// The host ties a waiting screen to the table.
  _ida.Future<void> claim(
    String code,
    int sittingId,
  ) => caller.callServerEndpoint<void>(
    'screen',
    'claim',
    {
      'code': code,
      'sittingId': sittingId,
    },
  );

  /// The host of a hall shows all its tables.
  _ida.Future<void> claimHall(
    String code,
    int hallId,
  ) => caller.callServerEndpoint<void>(
    'screen',
    'claimHall',
    {
      'code': code,
      'hallId': hallId,
    },
  );

  _ida.Stream<_icglesgz.TableEvent> watch(String token) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_icglesgz.TableEvent>,
        _icglesgz.TableEvent
      >(
        'screen',
        'watch',
        {'token': token},
        {},
      );
}

/// Places, chairs, cups and bigger evenings. Joining a table is always free.
/// {@category Endpoint}
class EndpointShop extends _isc.EndpointRef {
  EndpointShop(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shop';

  _ida.Future<List<_isusijdh.ShopItem>> list() =>
      caller.callServerEndpoint<List<_isusijdh.ShopItem>>(
        'shop',
        'list',
        {},
      );

  /// Whether buying is only practice here, without money.
  _ida.Future<bool> practice() => caller.callServerEndpoint<bool>(
    'shop',
    'practice',
    {},
  );

  _ida.Future<void> buy(String sku) => caller.callServerEndpoint<void>(
    'shop',
    'buy',
    {'sku': sku},
  );

  _ida.Future<List<_iksqzib0.Receipt>> receipts() =>
      caller.callServerEndpoint<List<_iksqzib0.Receipt>>(
        'shop',
        'receipts',
        {},
      );

  /// A look for a friend, as a code with a line from me.
  _ida.Future<_itvbmjbm.GiftCode> wrap(
    String sku,
    String note,
  ) => caller.callServerEndpoint<_itvbmjbm.GiftCode>(
    'shop',
    'wrap',
    {
      'sku': sku,
      'note': note,
    },
  );

  /// A present, or a code from the keepers.
  _ida.Future<_i8v51m2e.Present> redeem(String code) =>
      caller.callServerEndpoint<_i8v51m2e.Present>(
        'shop',
        'redeem',
        {'code': code},
      );

  /// 'place:rain' for my tables from now on, 'chair:bean' for me at any table,
  /// 'cup:kulhad' for my tables.
  _ida.Future<_iv7a0s3c.Player> use(String sku) =>
      caller.callServerEndpoint<_iv7a0s3c.Player>(
        'shop',
        'use',
        {'sku': sku},
      );
}

/// Opening a table and running it.
/// {@category Endpoint}
class EndpointSitting extends _isc.EndpointRef {
  EndpointSitting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sitting';

  _ida.Future<_iydts0rs.TableView> open(_i14v6ijc.Rules rules) =>
      caller.callServerEndpoint<_iydts0rs.TableView>(
        'sitting',
        'open',
        {'rules': rules},
      );

  _ida.Future<_i6uj90z4.SittingPeek> peek(String code) =>
      caller.callServerEndpoint<_i6uj90z4.SittingPeek>(
        'sitting',
        'peek',
        {'code': code},
      );

  _ida.Future<_iydts0rs.TableView> join(String code) =>
      caller.callServerEndpoint<_iydts0rs.TableView>(
        'sitting',
        'join',
        {'code': code},
      );

  _ida.Future<void> leave(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'leave',
    {'sittingId': sittingId},
  );

  /// Everything this person may see, now and after every change.
  _ida.Stream<_icglesgz.TableEvent> watch(int sittingId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_icglesgz.TableEvent>,
        _icglesgz.TableEvent
      >(
        'sitting',
        'watch',
        {'sittingId': sittingId},
        {},
      );

  /// The server's clock. A phone takes the middle of five tries.
  _ida.Future<int> time() => caller.callServerEndpoint<int>(
    'sitting',
    'time',
    {},
  );

  _ida.Future<void> rules(
    int sittingId,
    _i14v6ijc.Rules rules,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'rules',
    {
      'sittingId': sittingId,
      'rules': rules,
    },
  );

  _ida.Future<void> start(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'start',
    {'sittingId': sittingId},
  );

  _ida.Future<void> ready(
    int sittingId,
    bool on,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'ready',
    {
      'sittingId': sittingId,
      'on': on,
    },
  );

  _ida.Future<void> addMinute(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'addMinute',
    {'sittingId': sittingId},
  );

  _ida.Future<void> pause(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'pause',
    {'sittingId': sittingId},
  );

  _ida.Future<void> resume(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'resume',
    {'sittingId': sittingId},
  );

  _ida.Future<void> giveHost(
    int sittingId,
    int playerId,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'giveHost',
    {
      'sittingId': sittingId,
      'playerId': playerId,
    },
  );

  _ida.Future<void> sendOut(
    int sittingId,
    int playerId,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'sendOut',
    {
      'sittingId': sittingId,
      'playerId': playerId,
    },
  );

  _ida.Future<void> again(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'again',
    {'sittingId': sittingId},
  );

  /// Fixer Table: the boxes that look cracked.
  _ida.Future<void> crack(
    int sittingId,
    List<int> pieceIds,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'crack',
    {
      'sittingId': sittingId,
      'pieceIds': pieceIds,
    },
  );

  _ida.Future<void> takeSide(
    int sittingId,
    bool first,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'takeSide',
    {
      'sittingId': sittingId,
      'first': first,
    },
  );

  _ida.Future<void> pourSides(
    int sittingId,
    int a,
    int b,
  ) => caller.callServerEndpoint<void>(
    'sitting',
    'pourSides',
    {
      'sittingId': sittingId,
      'a': a,
      'b': b,
    },
  );

  _ida.Future<void> swapSides(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'swapSides',
    {'sittingId': sittingId},
  );

  _ida.Future<void> makeRound(int sittingId) => caller.callServerEndpoint<void>(
    'sitting',
    'makeRound',
    {'sittingId': sittingId},
  );
}

/// Turns, chits and chai.
/// {@category Endpoint}
class EndpointTalk extends _isc.EndpointRef {
  EndpointTalk(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'talk';

  _ida.Future<void> askToSpeak(
    int sittingId,
    int? buildOn,
    int? noteId,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'askToSpeak',
    {
      'sittingId': sittingId,
      'buildOn': buildOn,
      'noteId': noteId,
    },
  );

  /// The bell has rung and I would like one more minute.
  _ida.Future<void> more(int sittingId) => caller.callServerEndpoint<void>(
    'talk',
    'more',
    {'sittingId': sittingId},
  );

  _ida.Future<void> stepOut(int sittingId) => caller.callServerEndpoint<void>(
    'talk',
    'stepOut',
    {'sittingId': sittingId},
  );

  _ida.Future<void> saveNote(
    int sittingId,
    _ik7027s6.ChitKind kind,
    String text,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'saveNote',
    {
      'sittingId': sittingId,
      'kind': kind,
      'text': text,
    },
  );

  _ida.Future<void> done(int sittingId) => caller.callServerEndpoint<void>(
    'talk',
    'done',
    {'sittingId': sittingId},
  );

  _ida.Future<void> nameChit(
    int sittingId,
    int turnId,
    _ik7027s6.ChitKind kind,
    String text,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'nameChit',
    {
      'sittingId': sittingId,
      'turnId': turnId,
      'kind': kind,
      'text': text,
    },
  );

  _ida.Future<void> type(
    int sittingId,
    _ik7027s6.ChitKind kind,
    String text,
    int? buildOn,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'type',
    {
      'sittingId': sittingId,
      'kind': kind,
      'text': text,
      'buildOn': buildOn,
    },
  );

  /// 1 to 5, or 0 to skip. Refused for your own turn.
  _ida.Future<void> pour(
    int sittingId,
    int turnId,
    int value,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'pour',
    {
      'sittingId': sittingId,
      'turnId': turnId,
      'value': value,
    },
  );

  /// Tota thinks, then joins the line like everyone else.
  _ida.Future<void> askTota(
    int sittingId,
    String need,
  ) => caller.callServerEndpoint<void>(
    'talk',
    'askTota',
    {
      'sittingId': sittingId,
      'need': need,
    },
  );
}

/// Finding and agreeing on a problem.
/// {@category Endpoint}
class EndpointTopic extends _isc.EndpointRef {
  EndpointTopic(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'topic';

  _ida.Future<_iy2n494p.TopicCard> spin(_iw9zr0wz.TopicSize size) =>
      caller.callServerEndpoint<_iy2n494p.TopicCard>(
        'topic',
        'spin',
        {'size': size},
      );

  _ida.Future<List<_iy2n494p.TopicCard>> cards(_iw9zr0wz.TopicSize size) =>
      caller.callServerEndpoint<List<_iy2n494p.TopicCard>>(
        'topic',
        'cards',
        {'size': size},
      );

  _ida.Future<List<_iy2n494p.TopicCard>> debates() =>
      caller.callServerEndpoint<List<_iy2n494p.TopicCard>>(
        'topic',
        'debates',
        {},
      );

  /// Puts a topic up for the vote. Our own words pass the stop list first.
  _ida.Future<void> propose(
    int sittingId,
    String text,
    String? soThat,
    _iw9zr0wz.TopicSize size,
  ) => caller.callServerEndpoint<void>(
    'topic',
    'propose',
    {
      'sittingId': sittingId,
      'text': text,
      'soThat': soThat,
      'size': size,
    },
  );

  _ida.Future<void> vote(
    int sittingId,
    int topicId,
  ) => caller.callServerEndpoint<void>(
    'topic',
    'vote',
    {
      'sittingId': sittingId,
      'topicId': topicId,
    },
  );

  _ida.Future<void> describe(
    int sittingId,
    int topicId,
    List<String> affected,
    String done,
  ) => caller.callServerEndpoint<void>(
    'topic',
    'describe',
    {
      'sittingId': sittingId,
      'topicId': topicId,
      'affected': affected,
      'done': done,
    },
  );

  _ida.Future<void> skip(int sittingId) => caller.callServerEndpoint<void>(
    'topic',
    'skip',
    {'sittingId': sittingId},
  );

  /// Three topics from one word. The only AI before judging, and it waits to
  /// be asked.
  _ida.Future<List<_iy2n494p.TopicCard>> suggest(String word) =>
      caller.callServerEndpoint<List<_iy2n494p.TopicCard>>(
        'topic',
        'suggest',
        {'word': word},
      );
}

/// Speech to text. If it fails the turn goes on without captions.
/// {@category Endpoint}
class EndpointVoice extends _isc.EndpointRef {
  EndpointVoice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voice';

  /// Sound in, captions out to the whole table. Only the speaker is heard.
  /// Returns false when the listening service was not available.
  _ida.Future<bool> speak(
    int sittingId,
    int turnId,
    _ida.Stream<_idt.ByteData> audio,
  ) => caller.callStreamingServerEndpoint<_ida.Future<bool>, bool>(
    'voice',
    'speak',
    {
      'sittingId': sittingId,
      'turnId': turnId,
    },
    {'audio': audio},
  );

  /// The voice check: a few words, and what was heard.
  _ida.Future<String> check(_ida.Stream<_idt.ByteData> audio) =>
      caller.callStreamingServerEndpoint<_ida.Future<String>, String>(
        'voice',
        'check',
        {},
        {'audio': audio},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAnonymousIdp anonymousIdp = EndpointAnonymousIdp(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAccount account = EndpointAccount(this);

  late final EndpointCircle circle = EndpointCircle(this);

  late final EndpointHall hall = EndpointHall(this);

  late final EndpointKeeper keeper = EndpointKeeper(this);

  late final EndpointNearby nearby = EndpointNearby(this);

  late final EndpointOpen open = EndpointOpen(this);

  late final EndpointPlan plan = EndpointPlan(this);

  late final EndpointProblem problem = EndpointProblem(this);

  late final EndpointPublic public = EndpointPublic(this);

  late final EndpointSafety safety = EndpointSafety(this);

  late final EndpointScreen screen = EndpointScreen(this);

  late final EndpointShop shop = EndpointShop(this);

  late final EndpointSitting sitting = EndpointSitting(this);

  late final EndpointTalk talk = EndpointTalk(this);

  late final EndpointTopic topic = EndpointTopic(this);

  late final EndpointVoice voice = EndpointVoice(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'anonymousIdp': anonymousIdp,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'account': account,
    'circle': circle,
    'hall': hall,
    'keeper': keeper,
    'nearby': nearby,
    'open': open,
    'plan': plan,
    'problem': problem,
    'public': public,
    'safety': safety,
    'screen': screen,
    'shop': shop,
    'sitting': sitting,
    'talk': talk,
    'topic': topic,
    'voice': voice,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
