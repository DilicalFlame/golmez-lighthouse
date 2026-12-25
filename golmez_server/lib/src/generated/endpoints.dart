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
import 'dart:typed_data' as _idt;
import 'package:golmez_server/src/generated/chit_kind.dart' as _izar3a5t;
import 'package:golmez_server/src/generated/pace.dart' as _ikeyjb6b;
import 'package:golmez_server/src/generated/plan_piece.dart' as _iyopk86z;
import 'package:golmez_server/src/generated/plan_shape.dart' as _idz99aif;
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:golmez_server/src/generated/rules.dart' as _ia9o4bnp;
import 'package:golmez_server/src/generated/topic_card.dart' as _iaghs2kl;
import 'package:golmez_server/src/generated/topic_size.dart' as _i9sdlq4l;
import 'package:golmez_server/src/generated/topic_state.dart' as _ikk32at5;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/anonymous_idp_endpoint.dart' as _in0zita6;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/account_endpoint.dart' as _iaho7ul5;
import '../endpoints/circle_endpoint.dart' as _i35yc453;
import '../endpoints/hall_endpoint.dart' as _in47ro8x;
import '../endpoints/keeper_endpoint.dart' as _ifbkq9yz;
import '../endpoints/nearby_endpoint.dart' as _iwkz4h1c;
import '../endpoints/open_endpoint.dart' as _iaq7hb9o;
import '../endpoints/plan_endpoint.dart' as _ix8ykye2;
import '../endpoints/problem_endpoint.dart' as _ibeie6v7;
import '../endpoints/public_endpoint.dart' as _i4hkjnk3;
import '../endpoints/safety_endpoint.dart' as _ipwa84iq;
import '../endpoints/screen_endpoint.dart' as _i0xrd4ap;
import '../endpoints/shop_endpoint.dart' as _i4fqeydl;
import '../endpoints/sitting_endpoint.dart' as _iuhpgbdi;
import '../endpoints/talk_endpoint.dart' as _ic4y6mmn;
import '../endpoints/topic_endpoint.dart' as _ied50ud6;
import '../endpoints/voice_endpoint.dart' as _iq0gswfc;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'anonymousIdp': _in0zita6.AnonymousIdpEndpoint()
        ..initialize(
          server,
          'anonymousIdp',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'account': _iaho7ul5.AccountEndpoint()
        ..initialize(
          server,
          'account',
          null,
        ),
      'circle': _i35yc453.CircleEndpoint()
        ..initialize(
          server,
          'circle',
          null,
        ),
      'hall': _in47ro8x.HallEndpoint()
        ..initialize(
          server,
          'hall',
          null,
        ),
      'keeper': _ifbkq9yz.KeeperEndpoint()
        ..initialize(
          server,
          'keeper',
          null,
        ),
      'nearby': _iwkz4h1c.NearbyEndpoint()
        ..initialize(
          server,
          'nearby',
          null,
        ),
      'open': _iaq7hb9o.OpenEndpoint()
        ..initialize(
          server,
          'open',
          null,
        ),
      'plan': _ix8ykye2.PlanEndpoint()
        ..initialize(
          server,
          'plan',
          null,
        ),
      'problem': _ibeie6v7.ProblemEndpoint()
        ..initialize(
          server,
          'problem',
          null,
        ),
      'public': _i4hkjnk3.PublicEndpoint()
        ..initialize(
          server,
          'public',
          null,
        ),
      'safety': _ipwa84iq.SafetyEndpoint()
        ..initialize(
          server,
          'safety',
          null,
        ),
      'screen': _i0xrd4ap.ScreenEndpoint()
        ..initialize(
          server,
          'screen',
          null,
        ),
      'shop': _i4fqeydl.ShopEndpoint()
        ..initialize(
          server,
          'shop',
          null,
        ),
      'sitting': _iuhpgbdi.SittingEndpoint()
        ..initialize(
          server,
          'sitting',
          null,
        ),
      'talk': _ic4y6mmn.TalkEndpoint()
        ..initialize(
          server,
          'talk',
          null,
        ),
      'topic': _ied50ud6.TopicEndpoint()
        ..initialize(
          server,
          'topic',
          null,
        ),
      'voice': _iq0gswfc.VoiceEndpoint()
        ..initialize(
          server,
          'voice',
          null,
        ),
    };
    connectors['anonymousIdp'] = _is.EndpointConnector(
      name: 'anonymousIdp',
      endpoint: endpoints['anonymousIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['anonymousIdp'] as _in0zita6.AnonymousIdpEndpoint)
                      .login(
                        session,
                        token: params['token'],
                      ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['account'] = _is.EndpointConnector(
      name: 'account',
      endpoint: endpoints['account']!,
      methodConnectors: {
        'guest': _is.MethodConnector(
          name: 'guest',
          params: {
            'nickname': _is.ParameterDescription(
              name: 'nickname',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'person': _is.ParameterDescription(
              name: 'person',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'adult': _is.ParameterDescription(
              name: 'adult',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _iaho7ul5.AccountEndpoint).guest(
                    session,
                    params['nickname'],
                    params['person'],
                    params['adult'],
                  ),
        ),
        'settings': _is.MethodConnector(
          name: 'settings',
          params: {
            'textSize': _is.ParameterDescription(
              name: 'textSize',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'calm': _is.ParameterDescription(
              name: 'calm',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'captions': _is.ParameterDescription(
              name: 'captions',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'alwaysType': _is.ParameterDescription(
              name: 'alwaysType',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'keepWords': _is.ParameterDescription(
              name: 'keepWords',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'nearby': _is.ParameterDescription(
              name: 'nearby',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'hideShop': _is.ParameterDescription(
              name: 'hideShop',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'owlLanguage': _is.ParameterDescription(
              name: 'owlLanguage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _iaho7ul5.AccountEndpoint).settings(
                    session,
                    textSize: params['textSize'],
                    calm: params['calm'],
                    captions: params['captions'],
                    alwaysType: params['alwaysType'],
                    keepWords: params['keepWords'],
                    nearby: params['nearby'],
                    hideShop: params['hideShop'],
                    owlLanguage: params['owlLanguage'],
                  ),
        ),
        'export': _is.MethodConnector(
          name: 'export',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .export(session),
        ),
        'heardWarning': _is.MethodConnector(
          name: 'heardWarning',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .heardWarning(session),
        ),
        'me': _is.MethodConnector(
          name: 'me',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint).me(
                session,
              ),
        ),
        'carry': _is.MethodConnector(
          name: 'carry',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .carry(session),
        ),
        'bring': _is.MethodConnector(
          name: 'bring',
          params: {
            'secret': _is.ParameterDescription(
              name: 'secret',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _iaho7ul5.AccountEndpoint).bring(
                    session,
                    params['secret'],
                  ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _iaho7ul5.AccountEndpoint)
                  .delete(session),
        ),
      },
    );
    connectors['circle'] = _is.EndpointConnector(
      name: 'circle',
      endpoint: endpoints['circle']!,
      methodConnectors: {
        'mine': _is.MethodConnector(
          name: 'mine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['circle'] as _i35yc453.CircleEndpoint).mine(
                session,
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['circle'] as _i35yc453.CircleEndpoint).create(
                    session,
                    params['name'],
                  ),
        ),
        'join': _is.MethodConnector(
          name: 'join',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['circle'] as _i35yc453.CircleEndpoint).join(
                session,
                params['code'],
              ),
        ),
        'leave': _is.MethodConnector(
          name: 'leave',
          params: {
            'circleId': _is.ParameterDescription(
              name: 'circleId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['circle'] as _i35yc453.CircleEndpoint).leave(
                    session,
                    params['circleId'],
                  ),
        ),
        'call': _is.MethodConnector(
          name: 'call',
          params: {
            'circleId': _is.ParameterDescription(
              name: 'circleId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['circle'] as _i35yc453.CircleEndpoint).call(
                session,
                params['circleId'],
                params['sittingId'],
              ),
        ),
        'news': _is.MethodConnector(
          name: 'news',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['circle'] as _i35yc453.CircleEndpoint).news(
                session,
              ),
        ),
      },
    );
    connectors['hall'] = _is.EndpointConnector(
      name: 'hall',
      endpoint: endpoints['hall']!,
      methodConnectors: {
        'open': _is.MethodConnector(
          name: 'open',
          params: {
            'topic': _is.ParameterDescription(
              name: 'topic',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pace': _is.ParameterDescription(
              name: 'pace',
              type: _is.getType<_ikeyjb6b.Pace>(),
              nullable: false,
            ),
            'startsAt': _is.ParameterDescription(
              name: 'startsAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'expected': _is.ParameterDescription(
              name: 'expected',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).open(
                session,
                params['topic'],
                params['pace'],
                params['startsAt'],
                params['expected'],
              ),
        ),
        'join': _is.MethodConnector(
          name: 'join',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).join(
                session,
                params['hallId'],
              ),
        ),
        'leave': _is.MethodConnector(
          name: 'leave',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).leave(
                session,
                params['hallId'],
              ),
        ),
        'sit': _is.MethodConnector(
          name: 'sit',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).sit(
                session,
                params['hallId'],
              ),
        ),
        'pour': _is.MethodConnector(
          name: 'pour',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'table': _is.ParameterDescription(
              name: 'table',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'value': _is.ParameterDescription(
              name: 'value',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).pour(
                session,
                params['hallId'],
                params['table'],
                params['value'],
              ),
        ),
        'seatEveryone': _is.MethodConnector(
          name: 'seatEveryone',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['hall'] as _in47ro8x.HallEndpoint).seatEveryone(
                    session,
                    params['hallId'],
                  ),
        ),
        'message': _is.MethodConnector(
          name: 'message',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).message(
                session,
                params['hallId'],
                params['text'],
              ),
        ),
        'addMinute': _is.MethodConnector(
          name: 'addMinute',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'table': _is.ParameterDescription(
              name: 'table',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['hall'] as _in47ro8x.HallEndpoint).addMinute(
                    session,
                    params['hallId'],
                    params['table'],
                  ),
        ),
        'swap': _is.MethodConnector(
          name: 'swap',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).swap(
                session,
                params['hallId'],
              ),
        ),
        'next': _is.MethodConnector(
          name: 'next',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).next(
                session,
                params['hallId'],
              ),
        ),
        'report': _is.MethodConnector(
          name: 'report',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).report(
                session,
                params['hallId'],
              ),
        ),
        'events': _is.MethodConnector(
          name: 'events',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['hall'] as _in47ro8x.HallEndpoint).events(session),
        ),
        'cancel': _is.MethodConnector(
          name: 'cancel',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['hall'] as _in47ro8x.HallEndpoint).cancel(
                session,
                params['hallId'],
              ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['hall'] as _in47ro8x.HallEndpoint).watch(
                session,
                params['hallId'],
              ),
        ),
      },
    );
    connectors['keeper'] = _is.EndpointConnector(
      name: 'keeper',
      endpoint: endpoints['keeper']!,
      methodConnectors: {
        'am': _is.MethodConnector(
          name: 'am',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).am(session),
        ),
        'enter': _is.MethodConnector(
          name: 'enter',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).enter(
                    session,
                    params['code'],
                  ),
        ),
        'tonight': _is.MethodConnector(
          name: 'tonight',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .tonight(session),
        ),
        'topics': _is.MethodConnector(
          name: 'topics',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .topics(session),
        ),
        'saveTopic': _is.MethodConnector(
          name: 'saveTopic',
          params: {
            'card': _is.ParameterDescription(
              name: 'card',
              type: _is.getType<_iaghs2kl.TopicCard>(),
              nullable: false,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<_ikk32at5.TopicState>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).saveTopic(
                    session,
                    params['card'],
                    params['state'],
                  ),
        ),
        'plansWaiting': _is.MethodConnector(
          name: 'plansWaiting',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .plansWaiting(session),
        ),
        'clearPlan': _is.MethodConnector(
          name: 'clearPlan',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'yes': _is.ParameterDescription(
              name: 'yes',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).clearPlan(
                    session,
                    params['planId'],
                    params['yes'],
                  ),
        ),
        'reports': _is.MethodConnector(
          name: 'reports',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .reports(session),
        ),
        'who': _is.MethodConnector(
          name: 'who',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).who(
                session,
                params['reportId'],
                params['reason'],
              ),
        ),
        'decide': _is.MethodConnector(
          name: 'decide',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).decide(
                    session,
                    params['reportId'],
                    params['action'],
                  ),
        ),
        'costs': _is.MethodConnector(
          name: 'costs',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .costs(session),
        ),
        'setLimit': _is.MethodConnector(
          name: 'setLimit',
          params: {
            'rupees': _is.ParameterDescription(
              name: 'rupees',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).setLimit(
                    session,
                    params['rupees'],
                  ),
        ),
        'switches': _is.MethodConnector(
          name: 'switches',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .switches(session),
        ),
        'setSwitch': _is.MethodConnector(
          name: 'setSwitch',
          params: {
            'key': _is.ParameterDescription(
              name: 'key',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'on': _is.ParameterDescription(
              name: 'on',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).setSwitch(
                    session,
                    params['key'],
                    params['on'],
                  ),
        ),
        'gifts': _is.MethodConnector(
          name: 'gifts',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint)
                  .gifts(session),
        ),
        'makeGift': _is.MethodConnector(
          name: 'makeGift',
          params: {
            'sku': _is.ParameterDescription(
              name: 'sku',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'people': _is.ParameterDescription(
              name: 'people',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).makeGift(
                    session,
                    params['sku'],
                    params['people'],
                  ),
        ),
        'lab': _is.MethodConnector(
          name: 'lab',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).lab(
                session,
              ),
        ),
        'mark': _is.MethodConnector(
          name: 'mark',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'score': _is.ParameterDescription(
              name: 'score',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).mark(
                session,
                params['planId'],
                params['score'],
              ),
        ),
        'readAgain': _is.MethodConnector(
          name: 'readAgain',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['keeper'] as _ifbkq9yz.KeeperEndpoint).readAgain(
                    session,
                    params['planId'],
                  ),
        ),
      },
    );
    connectors['nearby'] = _is.EndpointConnector(
      name: 'nearby',
      endpoint: endpoints['nearby']!,
      methodConnectors: {
        'call': _is.MethodConnector(
          name: 'call',
          params: {
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['nearby'] as _iwkz4h1c.NearbyEndpoint).call(
                session,
                params['playerId'],
              ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['nearby'] as _iwkz4h1c.NearbyEndpoint).watch(
                session,
              ),
        ),
      },
    );
    connectors['open'] = _is.EndpointConnector(
      name: 'open',
      endpoint: endpoints['open']!,
      methodConnectors: {
        'allowed': _is.MethodConnector(
          name: 'allowed',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).allowed(
                session,
              ),
        ),
        'tables': _is.MethodConnector(
          name: 'tables',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['open'] as _iaq7hb9o.OpenEndpoint).tables(session),
        ),
        'sit': _is.MethodConnector(
          name: 'sit',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).sit(
                session,
                params['sittingId'],
              ),
        ),
        'askChair': _is.MethodConnector(
          name: 'askChair',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'why': _is.ParameterDescription(
              name: 'why',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).askChair(
                session,
                params['sittingId'],
                params['why'],
              ),
        ),
        'send': _is.MethodConnector(
          name: 'send',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).send(
                session,
                params['sittingId'],
                params['text'],
              ),
        ),
        'take': _is.MethodConnector(
          name: 'take',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'yes': _is.ParameterDescription(
              name: 'yes',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).take(
                session,
                params['sittingId'],
                params['id'],
                params['yes'],
              ),
        ),
        'giveChair': _is.MethodConnector(
          name: 'giveChair',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['open'] as _iaq7hb9o.OpenEndpoint).giveChair(
                    session,
                    params['sittingId'],
                    params['playerId'],
                  ),
        ),
        'hush': _is.MethodConnector(
          name: 'hush',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['open'] as _iaq7hb9o.OpenEndpoint).hush(
                session,
                params['sittingId'],
                params['playerId'],
              ),
        ),
        'removeChit': _is.MethodConnector(
          name: 'removeChit',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'chitId': _is.ParameterDescription(
              name: 'chitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['open'] as _iaq7hb9o.OpenEndpoint).removeChit(
                    session,
                    params['sittingId'],
                    params['chitId'],
                  ),
        ),
      },
    );
    connectors['plan'] = _is.EndpointConnector(
      name: 'plan',
      endpoint: endpoints['plan']!,
      methodConnectors: {
        'keep': _is.MethodConnector(
          name: 'keep',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'chitIds': _is.ParameterDescription(
              name: 'chitIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).keep(
                session,
                params['sittingId'],
                params['chitIds'],
              ),
        ),
        'chooseShape': _is.MethodConnector(
          name: 'chooseShape',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'shape': _is.ParameterDescription(
              name: 'shape',
              type: _is.getType<_idz99aif.PlanShape>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['plan'] as _ix8ykye2.PlanEndpoint).chooseShape(
                    session,
                    params['sittingId'],
                    params['shape'],
                  ),
        ),
        'fetch': _is.MethodConnector(
          name: 'fetch',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'chitId': _is.ParameterDescription(
              name: 'chitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).fetch(
                session,
                params['sittingId'],
                params['chitId'],
              ),
        ),
        'hold': _is.MethodConnector(
          name: 'hold',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pieceId': _is.ParameterDescription(
              name: 'pieceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).hold(
                session,
                params['sittingId'],
                params['pieceId'],
              ),
        ),
        'release': _is.MethodConnector(
          name: 'release',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pieceId': _is.ParameterDescription(
              name: 'pieceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).release(
                session,
                params['sittingId'],
                params['pieceId'],
              ),
        ),
        'move': _is.MethodConnector(
          name: 'move',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pieceId': _is.ParameterDescription(
              name: 'pieceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'x': _is.ParameterDescription(
              name: 'x',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'y': _is.ParameterDescription(
              name: 'y',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).move(
                session,
                params['sittingId'],
                params['pieceId'],
                params['x'],
                params['y'],
              ),
        ),
        'put': _is.MethodConnector(
          name: 'put',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'piece': _is.ParameterDescription(
              name: 'piece',
              type: _is.getType<_iyopk86z.PlanPiece>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).put(
                session,
                params['sittingId'],
                params['piece'],
              ),
        ),
        'remove': _is.MethodConnector(
          name: 'remove',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pieceId': _is.ParameterDescription(
              name: 'pieceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).remove(
                session,
                params['sittingId'],
                params['pieceId'],
              ),
        ),
        'undo': _is.MethodConnector(
          name: 'undo',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).undo(
                session,
                params['sittingId'],
              ),
        ),
        'seal': _is.MethodConnector(
          name: 'seal',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'yes': _is.ParameterDescription(
              name: 'yes',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).seal(
                session,
                params['sittingId'],
                params['yes'],
                params['reason'],
              ),
        ),
        'pourOwn': _is.MethodConnector(
          name: 'pourOwn',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'value': _is.ParameterDescription(
              name: 'value',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).pourOwn(
                session,
                params['sittingId'],
                params['value'],
              ),
        ),
        'mine': _is.MethodConnector(
          name: 'mine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['plan'] as _ix8ykye2.PlanEndpoint).mine(session),
        ),
        'get': _is.MethodConnector(
          name: 'get',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).get(
                session,
                params['planId'],
              ),
        ),
        'remake': _is.MethodConnector(
          name: 'remake',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pace': _is.ParameterDescription(
              name: 'pace',
              type: _is.getType<_ikeyjb6b.Pace>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).remake(
                session,
                params['planId'],
                params['pace'],
              ),
        ),
        'show': _is.MethodConnector(
          name: 'show',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'yes': _is.ParameterDescription(
              name: 'yes',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hideNames': _is.ParameterDescription(
              name: 'hideNames',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).show(
                session,
                params['planId'],
                params['yes'],
                params['hideNames'],
              ),
        ),
        'pourPublic': _is.MethodConnector(
          name: 'pourPublic',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'value': _is.ParameterDescription(
              name: 'value',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['plan'] as _ix8ykye2.PlanEndpoint).pourPublic(
                    session,
                    params['planId'],
                    params['value'],
                  ),
        ),
        'week': _is.MethodConnector(
          name: 'week',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['plan'] as _ix8ykye2.PlanEndpoint).week(session),
        ),
        'worked': _is.MethodConnector(
          name: 'worked',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['plan'] as _ix8ykye2.PlanEndpoint).worked(
                session,
                params['planId'],
                params['answer'],
              ),
        ),
      },
    );
    connectors['problem'] = _is.EndpointConnector(
      name: 'problem',
      endpoint: endpoints['problem']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['problem'] as _ibeie6v7.ProblemEndpoint)
                  .list(session),
        ),
        'enter': _is.MethodConnector(
          name: 'enter',
          params: {
            'problemId': _is.ParameterDescription(
              name: 'problemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'yes': _is.ParameterDescription(
              name: 'yes',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['problem'] as _ibeie6v7.ProblemEndpoint).enter(
                    session,
                    params['problemId'],
                    params['planId'],
                    params['yes'],
                  ),
        ),
        'post': _is.MethodConnector(
          name: 'post',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'by': _is.ParameterDescription(
              name: 'by',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'prize': _is.ParameterDescription(
              name: 'prize',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'closesAt': _is.ParameterDescription(
              name: 'closesAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['problem'] as _ibeie6v7.ProblemEndpoint).post(
                    session,
                    params['title'],
                    params['by'],
                    params['prize'],
                    params['closesAt'],
                  ),
        ),
        'entries': _is.MethodConnector(
          name: 'entries',
          params: {
            'problemId': _is.ParameterDescription(
              name: 'problemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['problem'] as _ibeie6v7.ProblemEndpoint).entries(
                    session,
                    params['problemId'],
                  ),
        ),
        'decide': _is.MethodConnector(
          name: 'decide',
          params: {
            'problemId': _is.ParameterDescription(
              name: 'problemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'entryId': _is.ParameterDescription(
              name: 'entryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['problem'] as _ibeie6v7.ProblemEndpoint).decide(
                    session,
                    params['problemId'],
                    params['entryId'],
                    params['reason'],
                  ),
        ),
      },
    );
    connectors['public'] = _is.EndpointConnector(
      name: 'public',
      endpoint: endpoints['public']!,
      methodConnectors: {
        'plan': _is.MethodConnector(
          name: 'plan',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['public'] as _i4hkjnk3.PublicEndpoint).plan(
                session,
                params['planId'],
              ),
        ),
      },
    );
    connectors['safety'] = _is.EndpointConnector(
      name: 'safety',
      endpoint: endpoints['safety']!,
      methodConnectors: {
        'block': _is.MethodConnector(
          name: 'block',
          params: {
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['safety'] as _ipwa84iq.SafetyEndpoint).block(
                    session,
                    params['playerId'],
                  ),
        ),
        'blocked': _is.MethodConnector(
          name: 'blocked',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['safety'] as _ipwa84iq.SafetyEndpoint)
                  .blocked(session)
                  .then(
                    (container) =>
                        _iz5htk8q.Protocol().mapContainerToJson(container),
                  ),
        ),
        'unblock': _is.MethodConnector(
          name: 'unblock',
          params: {
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['safety'] as _ipwa84iq.SafetyEndpoint).unblock(
                    session,
                    params['playerId'],
                  ),
        ),
        'report': _is.MethodConnector(
          name: 'report',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetId': _is.ParameterDescription(
              name: 'targetId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['safety'] as _ipwa84iq.SafetyEndpoint).report(
                    session,
                    params['sittingId'],
                    params['targetId'],
                    params['reason'],
                    params['note'],
                  ),
        ),
      },
    );
    connectors['screen'] = _is.EndpointConnector(
      name: 'screen',
      endpoint: endpoints['screen']!,
      methodConnectors: {
        'pair': _is.MethodConnector(
          name: 'pair',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['screen'] as _i0xrd4ap.ScreenEndpoint).pair(
                session,
              ),
        ),
        'claim': _is.MethodConnector(
          name: 'claim',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['screen'] as _i0xrd4ap.ScreenEndpoint).claim(
                    session,
                    params['code'],
                    params['sittingId'],
                  ),
        ),
        'claimHall': _is.MethodConnector(
          name: 'claimHall',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'hallId': _is.ParameterDescription(
              name: 'hallId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['screen'] as _i0xrd4ap.ScreenEndpoint).claimHall(
                    session,
                    params['code'],
                    params['hallId'],
                  ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['screen'] as _i0xrd4ap.ScreenEndpoint).watch(
                session,
                params['token'],
              ),
        ),
      },
    );
    connectors['shop'] = _is.EndpointConnector(
      name: 'shop',
      endpoint: endpoints['shop']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['shop'] as _i4fqeydl.ShopEndpoint).list(session),
        ),
        'practice': _is.MethodConnector(
          name: 'practice',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).practice(
                session,
              ),
        ),
        'buy': _is.MethodConnector(
          name: 'buy',
          params: {
            'sku': _is.ParameterDescription(
              name: 'sku',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).buy(
                session,
                params['sku'],
              ),
        ),
        'receipts': _is.MethodConnector(
          name: 'receipts',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).receipts(
                session,
              ),
        ),
        'wrap': _is.MethodConnector(
          name: 'wrap',
          params: {
            'sku': _is.ParameterDescription(
              name: 'sku',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).wrap(
                session,
                params['sku'],
                params['note'],
              ),
        ),
        'redeem': _is.MethodConnector(
          name: 'redeem',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).redeem(
                session,
                params['code'],
              ),
        ),
        'use': _is.MethodConnector(
          name: 'use',
          params: {
            'sku': _is.ParameterDescription(
              name: 'sku',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _i4fqeydl.ShopEndpoint).use(
                session,
                params['sku'],
              ),
        ),
      },
    );
    connectors['sitting'] = _is.EndpointConnector(
      name: 'sitting',
      endpoint: endpoints['sitting']!,
      methodConnectors: {
        'open': _is.MethodConnector(
          name: 'open',
          params: {
            'rules': _is.ParameterDescription(
              name: 'rules',
              type: _is.getType<_ia9o4bnp.Rules>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).open(
                    session,
                    params['rules'],
                  ),
        ),
        'peek': _is.MethodConnector(
          name: 'peek',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).peek(
                    session,
                    params['code'],
                  ),
        ),
        'join': _is.MethodConnector(
          name: 'join',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).join(
                    session,
                    params['code'],
                  ),
        ),
        'leave': _is.MethodConnector(
          name: 'leave',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).leave(
                    session,
                    params['sittingId'],
                  ),
        ),
        'time': _is.MethodConnector(
          name: 'time',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint)
                  .time(session),
        ),
        'rules': _is.MethodConnector(
          name: 'rules',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'rules': _is.ParameterDescription(
              name: 'rules',
              type: _is.getType<_ia9o4bnp.Rules>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).rules(
                    session,
                    params['sittingId'],
                    params['rules'],
                  ),
        ),
        'start': _is.MethodConnector(
          name: 'start',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).start(
                    session,
                    params['sittingId'],
                  ),
        ),
        'ready': _is.MethodConnector(
          name: 'ready',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'on': _is.ParameterDescription(
              name: 'on',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).ready(
                    session,
                    params['sittingId'],
                    params['on'],
                  ),
        ),
        'addMinute': _is.MethodConnector(
          name: 'addMinute',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).addMinute(
                    session,
                    params['sittingId'],
                  ),
        ),
        'pause': _is.MethodConnector(
          name: 'pause',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).pause(
                    session,
                    params['sittingId'],
                  ),
        ),
        'resume': _is.MethodConnector(
          name: 'resume',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).resume(
                    session,
                    params['sittingId'],
                  ),
        ),
        'giveHost': _is.MethodConnector(
          name: 'giveHost',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).giveHost(
                    session,
                    params['sittingId'],
                    params['playerId'],
                  ),
        ),
        'sendOut': _is.MethodConnector(
          name: 'sendOut',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'playerId': _is.ParameterDescription(
              name: 'playerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).sendOut(
                    session,
                    params['sittingId'],
                    params['playerId'],
                  ),
        ),
        'again': _is.MethodConnector(
          name: 'again',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).again(
                    session,
                    params['sittingId'],
                  ),
        ),
        'crack': _is.MethodConnector(
          name: 'crack',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pieceIds': _is.ParameterDescription(
              name: 'pieceIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).crack(
                    session,
                    params['sittingId'],
                    params['pieceIds'],
                  ),
        ),
        'takeSide': _is.MethodConnector(
          name: 'takeSide',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'first': _is.ParameterDescription(
              name: 'first',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).takeSide(
                    session,
                    params['sittingId'],
                    params['first'],
                  ),
        ),
        'pourSides': _is.MethodConnector(
          name: 'pourSides',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'a': _is.ParameterDescription(
              name: 'a',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'b': _is.ParameterDescription(
              name: 'b',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).pourSides(
                    session,
                    params['sittingId'],
                    params['a'],
                    params['b'],
                  ),
        ),
        'swapSides': _is.MethodConnector(
          name: 'swapSides',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).swapSides(
                    session,
                    params['sittingId'],
                  ),
        ),
        'makeRound': _is.MethodConnector(
          name: 'makeRound',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).makeRound(
                    session,
                    params['sittingId'],
                  ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['sitting'] as _iuhpgbdi.SittingEndpoint).watch(
                session,
                params['sittingId'],
              ),
        ),
      },
    );
    connectors['talk'] = _is.EndpointConnector(
      name: 'talk',
      endpoint: endpoints['talk']!,
      methodConnectors: {
        'askToSpeak': _is.MethodConnector(
          name: 'askToSpeak',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'buildOn': _is.ParameterDescription(
              name: 'buildOn',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'noteId': _is.ParameterDescription(
              name: 'noteId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).askToSpeak(
                    session,
                    params['sittingId'],
                    params['buildOn'],
                    params['noteId'],
                  ),
        ),
        'more': _is.MethodConnector(
          name: 'more',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).more(
                session,
                params['sittingId'],
              ),
        ),
        'stepOut': _is.MethodConnector(
          name: 'stepOut',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).stepOut(
                session,
                params['sittingId'],
              ),
        ),
        'saveNote': _is.MethodConnector(
          name: 'saveNote',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_izar3a5t.ChitKind>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).saveNote(
                session,
                params['sittingId'],
                params['kind'],
                params['text'],
              ),
        ),
        'done': _is.MethodConnector(
          name: 'done',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).done(
                session,
                params['sittingId'],
              ),
        ),
        'nameChit': _is.MethodConnector(
          name: 'nameChit',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'turnId': _is.ParameterDescription(
              name: 'turnId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_izar3a5t.ChitKind>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).nameChit(
                session,
                params['sittingId'],
                params['turnId'],
                params['kind'],
                params['text'],
              ),
        ),
        'type': _is.MethodConnector(
          name: 'type',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_izar3a5t.ChitKind>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'buildOn': _is.ParameterDescription(
              name: 'buildOn',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).type(
                session,
                params['sittingId'],
                params['kind'],
                params['text'],
                params['buildOn'],
              ),
        ),
        'pour': _is.MethodConnector(
          name: 'pour',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'turnId': _is.ParameterDescription(
              name: 'turnId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'value': _is.ParameterDescription(
              name: 'value',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).pour(
                session,
                params['sittingId'],
                params['turnId'],
                params['value'],
              ),
        ),
        'askTota': _is.MethodConnector(
          name: 'askTota',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'need': _is.ParameterDescription(
              name: 'need',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['talk'] as _ic4y6mmn.TalkEndpoint).askTota(
                session,
                params['sittingId'],
                params['need'],
              ),
        ),
      },
    );
    connectors['topic'] = _is.EndpointConnector(
      name: 'topic',
      endpoint: endpoints['topic']!,
      methodConnectors: {
        'spin': _is.MethodConnector(
          name: 'spin',
          params: {
            'size': _is.ParameterDescription(
              name: 'size',
              type: _is.getType<_i9sdlq4l.TopicSize>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topic'] as _ied50ud6.TopicEndpoint).spin(
                session,
                params['size'],
              ),
        ),
        'cards': _is.MethodConnector(
          name: 'cards',
          params: {
            'size': _is.ParameterDescription(
              name: 'size',
              type: _is.getType<_i9sdlq4l.TopicSize>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topic'] as _ied50ud6.TopicEndpoint).cards(
                session,
                params['size'],
              ),
        ),
        'debates': _is.MethodConnector(
          name: 'debates',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topic'] as _ied50ud6.TopicEndpoint)
                  .debates(session),
        ),
        'propose': _is.MethodConnector(
          name: 'propose',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'soThat': _is.ParameterDescription(
              name: 'soThat',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'size': _is.ParameterDescription(
              name: 'size',
              type: _is.getType<_i9sdlq4l.TopicSize>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topic'] as _ied50ud6.TopicEndpoint).propose(
                    session,
                    params['sittingId'],
                    params['text'],
                    params['soThat'],
                    params['size'],
                  ),
        ),
        'vote': _is.MethodConnector(
          name: 'vote',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'topicId': _is.ParameterDescription(
              name: 'topicId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topic'] as _ied50ud6.TopicEndpoint).vote(
                session,
                params['sittingId'],
                params['topicId'],
              ),
        ),
        'describe': _is.MethodConnector(
          name: 'describe',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'topicId': _is.ParameterDescription(
              name: 'topicId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'affected': _is.ParameterDescription(
              name: 'affected',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topic'] as _ied50ud6.TopicEndpoint).describe(
                    session,
                    params['sittingId'],
                    params['topicId'],
                    params['affected'],
                    params['done'],
                  ),
        ),
        'skip': _is.MethodConnector(
          name: 'skip',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['topic'] as _ied50ud6.TopicEndpoint).skip(
                session,
                params['sittingId'],
              ),
        ),
        'suggest': _is.MethodConnector(
          name: 'suggest',
          params: {
            'word': _is.ParameterDescription(
              name: 'word',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['topic'] as _ied50ud6.TopicEndpoint).suggest(
                    session,
                    params['word'],
                  ),
        ),
      },
    );
    connectors['voice'] = _is.EndpointConnector(
      name: 'voice',
      endpoint: endpoints['voice']!,
      methodConnectors: {
        'speak': _is.MethodStreamConnector(
          name: 'speak',
          params: {
            'sittingId': _is.ParameterDescription(
              name: 'sittingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'turnId': _is.ParameterDescription(
              name: 'turnId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {
            'audio': _is.StreamParameterDescription<_idt.ByteData>(
              name: 'audio',
              nullable: false,
            ),
          },
          returnType: _is.MethodStreamReturnType.futureType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['voice'] as _iq0gswfc.VoiceEndpoint).speak(
                session,
                params['sittingId'],
                params['turnId'],
                streamParams['audio']!.cast<_idt.ByteData>(),
              ),
        ),
        'check': _is.MethodStreamConnector(
          name: 'check',
          params: {},
          streamParams: {
            'audio': _is.StreamParameterDescription<_idt.ByteData>(
              name: 'audio',
              nullable: false,
            ),
          },
          returnType: _is.MethodStreamReturnType.futureType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['voice'] as _iq0gswfc.VoiceEndpoint).check(
                session,
                streamParams['audio']!.cast<_idt.ByteData>(),
              ),
        ),
      },
    );
  }
}
