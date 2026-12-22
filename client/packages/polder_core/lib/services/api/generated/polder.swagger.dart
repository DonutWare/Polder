// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element_parameter

import 'package:json_annotation/json_annotation.dart';
import 'package:json_annotation/json_annotation.dart' as json;
import 'package:collection/collection.dart';

import 'polder.models.swagger.dart';

import 'package:chopper/chopper.dart';

import 'client_mapping.dart';

import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show MultipartFile;
import 'package:chopper/chopper.dart' as chopper;

import 'polder.enums.swagger.dart' as enums;
import 'polder.metadata.swagger.dart';
export 'polder.enums.swagger.dart';
export 'polder.models.swagger.dart';

part 'polder.swagger.chopper.dart';

// **************************************************************************
// SwaggerChopperGenerator
// **************************************************************************

@ChopperApi()
abstract class Polder extends ChopperService {
  static Polder create({
    ChopperClient? client,
    http.Client? httpClient,
    Authenticator? authenticator,
    ErrorConverter? errorConverter,
    Converter? converter,
    Uri? baseUrl,
    List<Interceptor>? interceptors,
  }) {
    if (client != null) {
      return _$Polder(client);
    }

    final newClient = ChopperClient(
      services: [_$Polder()],
      converter: converter ?? $JsonSerializableConverter(),
      interceptors: interceptors ?? [],
      client: httpClient,
      authenticator: authenticator,
      errorConverter: errorConverter,
      baseUrl: baseUrl,
    );
    return _$Polder(newClient);
  }

  ///The logged-in user's app passwords, for WebDAV and other apps
  Future<chopper.Response<List<AppPassword>>> listAppPasswords() {
    generatedMapping.putIfAbsent(AppPassword, () => AppPassword.fromJsonFactory);

    return _listAppPasswords();
  }

  ///The logged-in user's app passwords, for WebDAV and other apps
  @GET(path: '/api/v1/account/app-passwords')
  Future<chopper.Response<List<AppPassword>>> _listAppPasswords({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user\'s app passwords, for WebDAV and other apps',
      operationId: 'listAppPasswords',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Create an app password; needs the account password and returns the new password once
  Future<chopper.Response<NewAppPassword>> createAppPassword({required AppPasswordRequest? body}) {
    generatedMapping.putIfAbsent(NewAppPassword, () => NewAppPassword.fromJsonFactory);

    return _createAppPassword(body: body);
  }

  ///Create an app password; needs the account password and returns the new password once
  @POST(path: '/api/v1/account/app-passwords', optionalBody: true)
  Future<chopper.Response<NewAppPassword>> _createAppPassword({
    @Body() required AppPasswordRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create an app password; needs the account password and returns the new password once',
      operationId: 'createAppPassword',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Revoke an app password; it stops working at once
  ///@param appPasswordID
  Future<chopper.Response> deleteAppPassword({required int? appPasswordID}) {
    return _deleteAppPassword(appPasswordID: appPasswordID);
  }

  ///Revoke an app password; it stops working at once
  ///@param appPasswordID
  @DELETE(path: '/api/v1/account/app-passwords/{appPasswordID}')
  Future<chopper.Response> _deleteAppPassword({
    @Path('appPasswordID') required int? appPasswordID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Revoke an app password; it stops working at once',
      operationId: 'deleteAppPassword',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Choose the theme and accent color the apps use for the logged-in user
  Future<chopper.Response<User>> setAppearance({required Appearance? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _setAppearance(body: body);
  }

  ///Choose the theme and accent color the apps use for the logged-in user
  @PUT(path: '/api/v1/account/appearance', optionalBody: true)
  Future<chopper.Response<User>> _setAppearance({
    @Body() required Appearance? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose the theme and accent color the apps use for the logged-in user',
      operationId: 'setAppearance',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Go back to showing the logged-in user's initials
  Future<chopper.Response<User>> removeAvatar() {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _removeAvatar();
  }

  ///Go back to showing the logged-in user's initials
  @DELETE(path: '/api/v1/account/avatar')
  Future<chopper.Response<User>> _removeAvatar({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Go back to showing the logged-in user\'s initials',
      operationId: 'removeAvatar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Replace the logged-in user's icon with the image in the request body
  Future<chopper.Response<User>> setAvatar({required Object? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _setAvatar(body: body);
  }

  ///Replace the logged-in user's icon with the image in the request body
  @PUT(path: '/api/v1/account/avatar', optionalBody: true)
  Future<chopper.Response<User>> _setAvatar({
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Replace the logged-in user\'s icon with the image in the request body',
      operationId: 'setAvatar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Which emails the logged-in user gets
  Future<chopper.Response<EmailPreferences>> getEmailPreferences() {
    generatedMapping.putIfAbsent(EmailPreferences, () => EmailPreferences.fromJsonFactory);

    return _getEmailPreferences();
  }

  ///Which emails the logged-in user gets
  @GET(path: '/api/v1/account/email-notifications')
  Future<chopper.Response<EmailPreferences>> _getEmailPreferences({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Which emails the logged-in user gets',
      operationId: 'getEmailPreferences',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Choose which emails the logged-in user gets; password emails are always sent
  Future<chopper.Response<EmailPreferences>> setEmailPreferences({required Preferences? body}) {
    generatedMapping.putIfAbsent(EmailPreferences, () => EmailPreferences.fromJsonFactory);

    return _setEmailPreferences(body: body);
  }

  ///Choose which emails the logged-in user gets; password emails are always sent
  @PUT(path: '/api/v1/account/email-notifications', optionalBody: true)
  Future<chopper.Response<EmailPreferences>> _setEmailPreferences({
    @Body() required Preferences? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose which emails the logged-in user gets; password emails are always sent',
      operationId: 'setEmailPreferences',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Single sign-on accounts linked to the logged-in user
  Future<chopper.Response<List<LinkedIdentity>>> listLinkedIdentities() {
    generatedMapping.putIfAbsent(LinkedIdentity, () => LinkedIdentity.fromJsonFactory);

    return _listLinkedIdentities();
  }

  ///Single sign-on accounts linked to the logged-in user
  @GET(path: '/api/v1/account/identities')
  Future<chopper.Response<List<LinkedIdentity>>> _listLinkedIdentities({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Single sign-on accounts linked to the logged-in user',
      operationId: 'listLinkedIdentities',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Finish linking with the code from the redirect URI and the PKCE verifier
  Future<chopper.Response<LinkedProvider>> confirmLinkIdentity({required ConfirmLinkRequest? body}) {
    generatedMapping.putIfAbsent(LinkedProvider, () => LinkedProvider.fromJsonFactory);

    return _confirmLinkIdentity(body: body);
  }

  ///Finish linking with the code from the redirect URI and the PKCE verifier
  @POST(path: '/api/v1/account/identities/confirm', optionalBody: true)
  Future<chopper.Response<LinkedProvider>> _confirmLinkIdentity({
    @Body() required ConfirmLinkRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Finish linking with the code from the redirect URI and the PKCE verifier',
      operationId: 'confirmLinkIdentity',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Unlink a single sign-on account
  ///@param identityID
  Future<chopper.Response> unlinkIdentity({required int? identityID}) {
    return _unlinkIdentity(identityID: identityID);
  }

  ///Unlink a single sign-on account
  ///@param identityID
  @DELETE(path: '/api/v1/account/identities/{identityID}')
  Future<chopper.Response> _unlinkIdentity({
    @Path('identityID') required int? identityID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Unlink a single sign-on account',
      operationId: 'unlinkIdentity',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Start linking an account at a provider; open the returned URL in a browser
  ///@param providerID
  Future<chopper.Response<LinkIdentityStart>> linkIdentity({
    required String? providerID,
    required LinkIdentityRequest? body,
  }) {
    generatedMapping.putIfAbsent(LinkIdentityStart, () => LinkIdentityStart.fromJsonFactory);

    return _linkIdentity(providerID: providerID, body: body);
  }

  ///Start linking an account at a provider; open the returned URL in a browser
  ///@param providerID
  @POST(path: '/api/v1/account/identities/{providerID}/link', optionalBody: true)
  Future<chopper.Response<LinkIdentityStart>> _linkIdentity({
    @Path('providerID') required String? providerID,
    @Body() required LinkIdentityRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Start linking an account at a provider; open the returned URL in a browser',
      operationId: 'linkIdentity',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Sign-ins on other devices waiting for this account's approval
  Future<chopper.Response<List<LoginRequest>>> listLoginRequests() {
    generatedMapping.putIfAbsent(LoginRequest, () => LoginRequest.fromJsonFactory);

    return _listLoginRequests();
  }

  ///Sign-ins on other devices waiting for this account's approval
  @GET(path: '/api/v1/account/login-requests')
  Future<chopper.Response<List<LoginRequest>>> _listLoginRequests({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Sign-ins on other devices waiting for this account\'s approval',
      operationId: 'listLoginRequests',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Approve a sign-in by typing the number the new device shows; a wrong number refuses it
  ///@param requestID
  Future<chopper.Response> approveLoginRequest({required String? requestID, required ApproveLoginInputBody? body}) {
    return _approveLoginRequest(requestID: requestID, body: body);
  }

  ///Approve a sign-in by typing the number the new device shows; a wrong number refuses it
  ///@param requestID
  @POST(path: '/api/v1/account/login-requests/{requestID}/approve', optionalBody: true)
  Future<chopper.Response> _approveLoginRequest({
    @Path('requestID') required String? requestID,
    @Body() required ApproveLoginInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Approve a sign-in by typing the number the new device shows; a wrong number refuses it',
      operationId: 'approveLoginRequest',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Refuse a sign-in on another device
  ///@param requestID
  Future<chopper.Response> denyLoginRequest({required String? requestID}) {
    return _denyLoginRequest(requestID: requestID);
  }

  ///Refuse a sign-in on another device
  ///@param requestID
  @POST(path: '/api/v1/account/login-requests/{requestID}/deny', optionalBody: true)
  Future<chopper.Response> _denyLoginRequest({
    @Path('requestID') required String? requestID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Refuse a sign-in on another device',
      operationId: 'denyLoginRequest',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Change the logged-in user's password; their other sessions are logged out
  Future<chopper.Response> changePassword({required PasswordChange? body}) {
    return _changePassword(body: body);
  }

  ///Change the logged-in user's password; their other sessions are logged out
  @PUT(path: '/api/v1/account/password', optionalBody: true)
  Future<chopper.Response> _changePassword({
    @Body() required PasswordChange? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change the logged-in user\'s password; their other sessions are logged out',
      operationId: 'changePassword',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Change the logged-in user's name and contact details
  Future<chopper.Response<User>> setProfile({required Profile? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _setProfile(body: body);
  }

  ///Change the logged-in user's name and contact details
  @PUT(path: '/api/v1/account/profile', optionalBody: true)
  Future<chopper.Response<User>> _setProfile({
    @Body() required Profile? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change the logged-in user\'s name and contact details',
      operationId: 'setProfile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Whether two-factor authentication is on for the logged-in user, and whether it's required
  Future<chopper.Response<TwoFactorSettings>> getTwoFactor() {
    generatedMapping.putIfAbsent(TwoFactorSettings, () => TwoFactorSettings.fromJsonFactory);

    return _getTwoFactor();
  }

  ///Whether two-factor authentication is on for the logged-in user, and whether it's required
  @GET(path: '/api/v1/account/two-factor')
  Future<chopper.Response<TwoFactorSettings>> _getTwoFactor({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Whether two-factor authentication is on for the logged-in user, and whether it\'s required',
      operationId: 'getTwoFactor',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Turn two-factor authentication on with a first code from the app; returns the recovery codes once
  Future<chopper.Response<RecoveryCodes>> confirmTwoFactorSetup({required TwoFactorCodeRequest? body}) {
    generatedMapping.putIfAbsent(RecoveryCodes, () => RecoveryCodes.fromJsonFactory);

    return _confirmTwoFactorSetup(body: body);
  }

  ///Turn two-factor authentication on with a first code from the app; returns the recovery codes once
  @POST(path: '/api/v1/account/two-factor/confirm', optionalBody: true)
  Future<chopper.Response<RecoveryCodes>> _confirmTwoFactorSetup({
    @Body() required TwoFactorCodeRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Turn two-factor authentication on with a first code from the app; returns the recovery codes once',
      operationId: 'confirmTwoFactorSetup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Turn two-factor authentication off, unless the server requires it
  Future<chopper.Response> disableTwoFactor({required TwoFactorPasswordRequest? body}) {
    return _disableTwoFactor(body: body);
  }

  ///Turn two-factor authentication off, unless the server requires it
  @POST(path: '/api/v1/account/two-factor/disable', optionalBody: true)
  Future<chopper.Response> _disableTwoFactor({
    @Body() required TwoFactorPasswordRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Turn two-factor authentication off, unless the server requires it',
      operationId: 'disableTwoFactor',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Replace the recovery codes; the old ones stop working
  Future<chopper.Response<RecoveryCodes>> regenerateRecoveryCodes({required TwoFactorPasswordRequest? body}) {
    generatedMapping.putIfAbsent(RecoveryCodes, () => RecoveryCodes.fromJsonFactory);

    return _regenerateRecoveryCodes(body: body);
  }

  ///Replace the recovery codes; the old ones stop working
  @POST(path: '/api/v1/account/two-factor/recovery-codes', optionalBody: true)
  Future<chopper.Response<RecoveryCodes>> _regenerateRecoveryCodes({
    @Body() required TwoFactorPasswordRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Replace the recovery codes; the old ones stop working',
      operationId: 'regenerateRecoveryCodes',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Start setting up two-factor authentication; returns the key for the authenticator app
  Future<chopper.Response<TwoFactorSetup>> beginTwoFactorSetup({required TwoFactorPasswordRequest? body}) {
    generatedMapping.putIfAbsent(TwoFactorSetup, () => TwoFactorSetup.fromJsonFactory);

    return _beginTwoFactorSetup(body: body);
  }

  ///Start setting up two-factor authentication; returns the key for the authenticator app
  @POST(path: '/api/v1/account/two-factor/setup', optionalBody: true)
  Future<chopper.Response<TwoFactorSetup>> _beginTwoFactorSetup({
    @Body() required TwoFactorPasswordRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Start setting up two-factor authentication; returns the key for the authenticator app',
      operationId: 'beginTwoFactorSetup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["account"],
      deprecated: false,
    ),
  });

  ///Page through what happened to files and sessions, newest first
  ///@param user me, all, or a user id; anything but your own activity needs the administrator role
  ///@param before Cursor from the previous page; 0 starts at the newest
  ///@param limit Maximum number of entries to return; the server caps it
  Future<chopper.Response<LogPage>> listActivity({String? user, int? before, int? limit}) {
    generatedMapping.putIfAbsent(LogPage, () => LogPage.fromJsonFactory);

    return _listActivity(user: user, before: before, limit: limit);
  }

  ///Page through what happened to files and sessions, newest first
  ///@param user me, all, or a user id; anything but your own activity needs the administrator role
  ///@param before Cursor from the previous page; 0 starts at the newest
  ///@param limit Maximum number of entries to return; the server caps it
  @GET(path: '/api/v1/activity')
  Future<chopper.Response<LogPage>> _listActivity({
    @Query('user') String? user,
    @Query('before') int? before,
    @Query('limit') int? limit,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Page through what happened to files and sessions, newest first',
      operationId: 'listActivity',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["activity"],
      deprecated: false,
    ),
  });

  ///Uploads and downloads in progress
  ///@param user me, all, or a user id; anything but your own transfers needs the administrator role
  Future<chopper.Response<LiveTransfers>> listLiveTransfers({String? user}) {
    generatedMapping.putIfAbsent(LiveTransfers, () => LiveTransfers.fromJsonFactory);

    return _listLiveTransfers(user: user);
  }

  ///Uploads and downloads in progress
  ///@param user me, all, or a user id; anything but your own transfers needs the administrator role
  @GET(path: '/api/v1/activity/live')
  Future<chopper.Response<LiveTransfers>> _listLiveTransfers({
    @Query('user') String? user,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Uploads and downloads in progress',
      operationId: 'listLiveTransfers',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["activity"],
      deprecated: false,
    ),
  });

  ///Single sign-on providers
  Future<chopper.Response<List<AuthProvider>>> listAuthProviders() {
    generatedMapping.putIfAbsent(AuthProvider, () => AuthProvider.fromJsonFactory);

    return _listAuthProviders();
  }

  ///Single sign-on providers
  @GET(path: '/api/v1/admin/auth-providers')
  Future<chopper.Response<List<AuthProvider>>> _listAuthProviders({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Single sign-on providers',
      operationId: 'listAuthProviders',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Add a single sign-on provider
  Future<chopper.Response<AuthProvider>> createAuthProvider({required NewAuthProvider? body}) {
    generatedMapping.putIfAbsent(AuthProvider, () => AuthProvider.fromJsonFactory);

    return _createAuthProvider(body: body);
  }

  ///Add a single sign-on provider
  @POST(path: '/api/v1/admin/auth-providers', optionalBody: true)
  Future<chopper.Response<AuthProvider>> _createAuthProvider({
    @Body() required NewAuthProvider? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Add a single sign-on provider',
      operationId: 'createAuthProvider',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Choose the order of the sign-in buttons
  Future<chopper.Response<List<AuthProvider>>> reorderAuthProviders({required ProviderOrder? body}) {
    generatedMapping.putIfAbsent(AuthProvider, () => AuthProvider.fromJsonFactory);

    return _reorderAuthProviders(body: body);
  }

  ///Choose the order of the sign-in buttons
  @PUT(path: '/api/v1/admin/auth-providers/order', optionalBody: true)
  Future<chopper.Response<List<AuthProvider>>> _reorderAuthProviders({
    @Body() required ProviderOrder? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose the order of the sign-in buttons',
      operationId: 'reorderAuthProviders',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Providers that are quick to set up, with what each needs
  Future<chopper.Response<List<AuthProviderPreset>>> listAuthProviderPresets() {
    generatedMapping.putIfAbsent(AuthProviderPreset, () => AuthProviderPreset.fromJsonFactory);

    return _listAuthProviderPresets();
  }

  ///Providers that are quick to set up, with what each needs
  @GET(path: '/api/v1/admin/auth-providers/presets')
  Future<chopper.Response<List<AuthProviderPreset>>> _listAuthProviderPresets({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Providers that are quick to set up, with what each needs',
      operationId: 'listAuthProviderPresets',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Remove a single sign-on provider and every account link to it
  ///@param providerID
  Future<chopper.Response> deleteAuthProvider({required String? providerID}) {
    return _deleteAuthProvider(providerID: providerID);
  }

  ///Remove a single sign-on provider and every account link to it
  ///@param providerID
  @DELETE(path: '/api/v1/admin/auth-providers/{providerID}')
  Future<chopper.Response> _deleteAuthProvider({
    @Path('providerID') required String? providerID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove a single sign-on provider and every account link to it',
      operationId: 'deleteAuthProvider',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Change a single sign-on provider
  ///@param providerID
  Future<chopper.Response<AuthProvider>> updateAuthProvider({
    required String? providerID,
    required AuthProviderChanges? body,
  }) {
    generatedMapping.putIfAbsent(AuthProvider, () => AuthProvider.fromJsonFactory);

    return _updateAuthProvider(providerID: providerID, body: body);
  }

  ///Change a single sign-on provider
  ///@param providerID
  @PATCH(path: '/api/v1/admin/auth-providers/{providerID}', optionalBody: true)
  Future<chopper.Response<AuthProvider>> _updateAuthProvider({
    @Path('providerID') required String? providerID,
    @Body() required AuthProviderChanges? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change a single sign-on provider',
      operationId: 'updateAuthProvider',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Check that the provider can be reached and is set up right
  ///@param providerID
  Future<chopper.Response<AuthProviderTest>> testAuthProvider({required String? providerID}) {
    generatedMapping.putIfAbsent(AuthProviderTest, () => AuthProviderTest.fromJsonFactory);

    return _testAuthProvider(providerID: providerID);
  }

  ///Check that the provider can be reached and is set up right
  ///@param providerID
  @POST(path: '/api/v1/admin/auth-providers/{providerID}/test', optionalBody: true)
  Future<chopper.Response<AuthProviderTest>> _testAuthProvider({
    @Path('providerID') required String? providerID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Check that the provider can be reached and is set up right',
      operationId: 'testAuthProvider',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Add the image in the request body to the login screen's backgrounds
  Future<chopper.Response<Branding>> addBrandingBackground({required Object? body}) {
    generatedMapping.putIfAbsent(Branding, () => Branding.fromJsonFactory);

    return _addBrandingBackground(body: body);
  }

  ///Add the image in the request body to the login screen's backgrounds
  @POST(path: '/api/v1/admin/branding/backgrounds', optionalBody: true)
  Future<chopper.Response<Branding>> _addBrandingBackground({
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Add the image in the request body to the login screen\'s backgrounds',
      operationId: 'addBrandingBackground',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Remove one of the login screen's backgrounds
  ///@param imageID
  Future<chopper.Response> removeBrandingBackground({required String? imageID}) {
    return _removeBrandingBackground(imageID: imageID);
  }

  ///Remove one of the login screen's backgrounds
  ///@param imageID
  @DELETE(path: '/api/v1/admin/branding/backgrounds/{imageID}')
  Future<chopper.Response> _removeBrandingBackground({
    @Path('imageID') required String? imageID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove one of the login screen\'s backgrounds',
      operationId: 'removeBrandingBackground',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Go back to the apps' own icon
  Future<chopper.Response> removeBrandingIcon() {
    return _removeBrandingIcon();
  }

  ///Go back to the apps' own icon
  @DELETE(path: '/api/v1/admin/branding/icon')
  Future<chopper.Response> _removeBrandingIcon({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Go back to the apps\' own icon',
      operationId: 'removeBrandingIcon',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Replace the server's icon with the image in the request body
  Future<chopper.Response<Branding>> setBrandingIcon({required Object? body}) {
    generatedMapping.putIfAbsent(Branding, () => Branding.fromJsonFactory);

    return _setBrandingIcon(body: body);
  }

  ///Replace the server's icon with the image in the request body
  @PUT(path: '/api/v1/admin/branding/icon', optionalBody: true)
  Future<chopper.Response<Branding>> _setBrandingIcon({
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Replace the server\'s icon with the image in the request body',
      operationId: 'setBrandingIcon',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Servers this server federates with
  Future<chopper.Response<List<Server>>> listTrustedServers() {
    generatedMapping.putIfAbsent(Server, () => Server.fromJsonFactory);

    return _listTrustedServers();
  }

  ///Servers this server federates with
  @GET(path: '/api/v1/admin/federation/servers')
  Future<chopper.Response<List<Server>>> _listTrustedServers({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Servers this server federates with',
      operationId: 'listTrustedServers',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Trust a server for federated sharing; its signing key is pinned
  Future<chopper.Response<Server>> addTrustedServer({required TrustedServerRequest? body}) {
    generatedMapping.putIfAbsent(Server, () => Server.fromJsonFactory);

    return _addTrustedServer(body: body);
  }

  ///Trust a server for federated sharing; its signing key is pinned
  @POST(path: '/api/v1/admin/federation/servers', optionalBody: true)
  Future<chopper.Response<Server>> _addTrustedServer({
    @Body() required TrustedServerRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Trust a server for federated sharing; its signing key is pinned',
      operationId: 'addTrustedServer',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Stop trusting a server; every share with it ends
  ///@param serverID
  Future<chopper.Response> removeTrustedServer({required int? serverID}) {
    return _removeTrustedServer(serverID: serverID);
  }

  ///Stop trusting a server; every share with it ends
  ///@param serverID
  @DELETE(path: '/api/v1/admin/federation/servers/{serverID}')
  Future<chopper.Response> _removeTrustedServer({
    @Path('serverID') required int? serverID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Stop trusting a server; every share with it ends',
      operationId: 'removeTrustedServer',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Change how a trusted server is reached and checked
  ///@param serverID
  Future<chopper.Response<Server>> updateTrustedServer({required int? serverID, required ServerOptions? body}) {
    generatedMapping.putIfAbsent(Server, () => Server.fromJsonFactory);

    return _updateTrustedServer(serverID: serverID, body: body);
  }

  ///Change how a trusted server is reached and checked
  ///@param serverID
  @PATCH(path: '/api/v1/admin/federation/servers/{serverID}', optionalBody: true)
  Future<chopper.Response<Server>> _updateTrustedServer({
    @Path('serverID') required int? serverID,
    @Body() required ServerOptions? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change how a trusted server is reached and checked',
      operationId: 'updateTrustedServer',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Discover a trusted server again and pin its current signing key
  ///@param serverID
  Future<chopper.Response<Server>> refreshTrustedServer({required int? serverID}) {
    generatedMapping.putIfAbsent(Server, () => Server.fromJsonFactory);

    return _refreshTrustedServer(serverID: serverID);
  }

  ///Discover a trusted server again and pin its current signing key
  ///@param serverID
  @POST(path: '/api/v1/admin/federation/servers/{serverID}/refresh', optionalBody: true)
  Future<chopper.Response<Server>> _refreshTrustedServer({
    @Path('serverID') required int? serverID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Discover a trusted server again and pin its current signing key',
      operationId: 'refreshTrustedServer',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Page through the server log, newest first
  ///@param level Leave out entries below this level
  ///@param component Only entries from this part of the server
  ///@param q Only entries whose message or attributes contain this text, ignoring case
  ///@param before Cursor from the previous page; empty starts at the newest
  ///@param limit Maximum number of entries to return; the server caps it
  Future<chopper.Response<ServerLogPage>> listLogs({
    enums.ApiV1AdminLogsGetLevel? level,
    String? component,
    String? q,
    String? before,
    int? limit,
  }) {
    generatedMapping.putIfAbsent(ServerLogPage, () => ServerLogPage.fromJsonFactory);

    return _listLogs(level: level?.value?.toString(), component: component, q: q, before: before, limit: limit);
  }

  ///Page through the server log, newest first
  ///@param level Leave out entries below this level
  ///@param component Only entries from this part of the server
  ///@param q Only entries whose message or attributes contain this text, ignoring case
  ///@param before Cursor from the previous page; empty starts at the newest
  ///@param limit Maximum number of entries to return; the server caps it
  @GET(path: '/api/v1/admin/logs')
  Future<chopper.Response<ServerLogPage>> _listLogs({
    @Query('level') String? level,
    @Query('component') String? component,
    @Query('q') String? q,
    @Query('before') String? before,
    @Query('limit') int? limit,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Page through the server log, newest first',
      operationId: 'listLogs',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Parts of the server that appear in the log
  Future<chopper.Response<LogComponents>> listLogComponents() {
    generatedMapping.putIfAbsent(LogComponents, () => LogComponents.fromJsonFactory);

    return _listLogComponents();
  }

  ///Parts of the server that appear in the log
  @GET(path: '/api/v1/admin/logs/components')
  Future<chopper.Response<LogComponents>> _listLogComponents({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Parts of the server that appear in the log',
      operationId: 'listLogComponents',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///The log files, one per day, newest first
  Future<chopper.Response<LogFiles>> listLogFiles() {
    generatedMapping.putIfAbsent(LogFiles, () => LogFiles.fromJsonFactory);

    return _listLogFiles();
  }

  ///The log files, one per day, newest first
  @GET(path: '/api/v1/admin/logs/files')
  Future<chopper.Response<LogFiles>> _listLogFiles({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The log files, one per day, newest first',
      operationId: 'listLogFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Download one day's log file as JSON lines
  ///@param name
  Future<chopper.Response<Stream<List<int>>>> downloadLogFile({required String? name}) {
    return _downloadLogFile(name: name);
  }

  ///Download one day's log file as JSON lines
  ///@param name
  @GET(path: '/api/v1/admin/logs/files/{name}')
  Future<chopper.Response<Stream<List<int>>>> _downloadLogFile({
    @Path('name') required String? name,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download one day\'s log file as JSON lines',
      operationId: 'downloadLogFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Send a test email with the current mail server settings
  Future<chopper.Response> sendTestEmail({required TestEmailRequest? body}) {
    return _sendTestEmail(body: body);
  }

  ///Send a test email with the current mail server settings
  @POST(path: '/api/v1/admin/mail/test', optionalBody: true)
  Future<chopper.Response> _sendTestEmail({
    @Body() required TestEmailRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Send a test email with the current mail server settings',
      operationId: 'sendTestEmail',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Make every file's preview again in the background
  Future<chopper.Response<PreviewRegeneration>> regeneratePreviews() {
    generatedMapping.putIfAbsent(PreviewRegeneration, () => PreviewRegeneration.fromJsonFactory);

    return _regeneratePreviews();
  }

  ///Make every file's preview again in the background
  @POST(path: '/api/v1/admin/previews/regenerate', optionalBody: true)
  Future<chopper.Response<PreviewRegeneration>> _regeneratePreviews({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Make every file\'s preview again in the background',
      operationId: 'regeneratePreviews',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///State of the search index and of reading text from files
  Future<chopper.Response<SearchStatus>> getSearchStatus() {
    generatedMapping.putIfAbsent(SearchStatus, () => SearchStatus.fromJsonFactory);

    return _getSearchStatus();
  }

  ///State of the search index and of reading text from files
  @GET(path: '/api/v1/admin/search')
  Future<chopper.Response<SearchStatus>> _getSearchStatus({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'State of the search index and of reading text from files',
      operationId: 'getSearchStatus',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Rebuild the search index from scratch in the background
  Future<chopper.Response> rebuildSearchIndex() {
    return _rebuildSearchIndex();
  }

  ///Rebuild the search index from scratch in the background
  @POST(path: '/api/v1/admin/search/rebuild', optionalBody: true)
  Future<chopper.Response> _rebuildSearchIndex({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Rebuild the search index from scratch in the background',
      operationId: 'rebuildSearchIndex',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Server-wide settings
  Future<chopper.Response<ServerSettings>> getServerSettings() {
    generatedMapping.putIfAbsent(ServerSettings, () => ServerSettings.fromJsonFactory);

    return _getServerSettings();
  }

  ///Server-wide settings
  @GET(path: '/api/v1/admin/settings')
  Future<chopper.Response<ServerSettings>> _getServerSettings({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Server-wide settings',
      operationId: 'getServerSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Change server-wide settings
  Future<chopper.Response<ServerSettings>> updateServerSettings({required ServerSettingsChanges? body}) {
    generatedMapping.putIfAbsent(ServerSettings, () => ServerSettings.fromJsonFactory);

    return _updateServerSettings(body: body);
  }

  ///Change server-wide settings
  @PATCH(path: '/api/v1/admin/settings', optionalBody: true)
  Future<chopper.Response<ServerSettings>> _updateServerSettings({
    @Body() required ServerSettingsChanges? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change server-wide settings',
      operationId: 'updateServerSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///List all users
  Future<chopper.Response<List<User>>> listUsers() {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _listUsers();
  }

  ///List all users
  @GET(path: '/api/v1/admin/users')
  Future<chopper.Response<List<User>>> _listUsers({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List all users',
      operationId: 'listUsers',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Create a user
  Future<chopper.Response<User>> createUser({required NewUser? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _createUser(body: body);
  }

  ///Create a user
  @POST(path: '/api/v1/admin/users', optionalBody: true)
  Future<chopper.Response<User>> _createUser({
    @Body() required NewUser? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a user',
      operationId: 'createUser',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Delete a user; their files are archived on the server
  ///@param userID
  Future<chopper.Response> deleteUser({required int? userID}) {
    return _deleteUser(userID: userID);
  }

  ///Delete a user; their files are archived on the server
  ///@param userID
  @DELETE(path: '/api/v1/admin/users/{userID}')
  Future<chopper.Response> _deleteUser({
    @Path('userID') required int? userID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete a user; their files are archived on the server',
      operationId: 'deleteUser',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Change a user; password changes and disabling log the user out
  ///@param userID
  Future<chopper.Response<User>> updateUser({required int? userID, required Changes? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _updateUser(userID: userID, body: body);
  }

  ///Change a user; password changes and disabling log the user out
  ///@param userID
  @PATCH(path: '/api/v1/admin/users/{userID}', optionalBody: true)
  Future<chopper.Response<User>> _updateUser({
    @Path('userID') required int? userID,
    @Body() required Changes? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change a user; password changes and disabling log the user out',
      operationId: 'updateUser',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Give a user the full grace period again to set up two-factor authentication
  ///@param userID
  Future<chopper.Response<User>> extendUserTwoFactorDeadline({required int? userID}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _extendUserTwoFactorDeadline(userID: userID);
  }

  ///Give a user the full grace period again to set up two-factor authentication
  ///@param userID
  @POST(path: '/api/v1/admin/users/{userID}/two-factor/extend', optionalBody: true)
  Future<chopper.Response<User>> _extendUserTwoFactorDeadline({
    @Path('userID') required int? userID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Give a user the full grace period again to set up two-factor authentication',
      operationId: 'extendUserTwoFactorDeadline',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Turn a user's two-factor authentication off and log them out everywhere, for when they lost their device
  ///@param userID
  Future<chopper.Response<User>> resetUserTwoFactor({required int? userID}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _resetUserTwoFactor(userID: userID);
  }

  ///Turn a user's two-factor authentication off and log them out everywhere, for when they lost their device
  ///@param userID
  @POST(path: '/api/v1/admin/users/{userID}/two-factor/reset', optionalBody: true)
  Future<chopper.Response<User>> _resetUserTwoFactor({
    @Path('userID') required int? userID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary:
          'Turn a user\'s two-factor authentication off and log them out everywhere, for when they lost their device',
      operationId: 'resetUserTwoFactor',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["admin"],
      deprecated: false,
    ),
  });

  ///Ask a signed-in device of the account to approve this sign-in
  Future<chopper.Response<DeviceLoginStart>> startDeviceLogin({required DeviceLoginRequest? body}) {
    generatedMapping.putIfAbsent(DeviceLoginStart, () => DeviceLoginStart.fromJsonFactory);

    return _startDeviceLogin(body: body);
  }

  ///Ask a signed-in device of the account to approve this sign-in
  @POST(path: '/api/v1/auth/device-login', optionalBody: true)
  Future<chopper.Response<DeviceLoginStart>> _startDeviceLogin({
    @Body() required DeviceLoginRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Ask a signed-in device of the account to approve this sign-in',
      operationId: 'startDeviceLogin',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Stop waiting for approval
  ///@param requestID
  Future<chopper.Response> cancelDeviceLogin({required String? requestID, required PollTokenBody? body}) {
    return _cancelDeviceLogin(requestID: requestID, body: body);
  }

  ///Stop waiting for approval
  ///@param requestID
  @POST(path: '/api/v1/auth/device-login/{requestID}/cancel', optionalBody: true)
  Future<chopper.Response> _cancelDeviceLogin({
    @Path('requestID') required String? requestID,
    @Body() required PollTokenBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Stop waiting for approval',
      operationId: 'cancelDeviceLogin',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Whether the sign-in was approved; the first approved answer carries the token pair
  ///@param requestID
  Future<chopper.Response<DeviceLoginResult>> getDeviceLoginStatus({
    required String? requestID,
    required PollTokenBody? body,
  }) {
    generatedMapping.putIfAbsent(DeviceLoginResult, () => DeviceLoginResult.fromJsonFactory);

    return _getDeviceLoginStatus(requestID: requestID, body: body);
  }

  ///Whether the sign-in was approved; the first approved answer carries the token pair
  ///@param requestID
  @POST(path: '/api/v1/auth/device-login/{requestID}/status', optionalBody: true)
  Future<chopper.Response<DeviceLoginResult>> _getDeviceLoginStatus({
    @Path('requestID') required String? requestID,
    @Body() required PollTokenBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Whether the sign-in was approved; the first approved answer carries the token pair',
      operationId: 'getDeviceLoginStatus',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Log in and get a token pair
  Future<chopper.Response<TokenPair>> login({required CredentialsRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _login(body: body);
  }

  ///Log in and get a token pair
  @POST(path: '/api/v1/auth/login', optionalBody: true)
  Future<chopper.Response<TokenPair>> _login({
    @Body() required CredentialsRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Log in and get a token pair',
      operationId: 'login',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Revoke a refresh token
  Future<chopper.Response> logout({required RefreshRequest? body}) {
    return _logout(body: body);
  }

  ///Revoke a refresh token
  @POST(path: '/api/v1/auth/logout', optionalBody: true)
  Future<chopper.Response> _logout({
    @Body() required RefreshRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Revoke a refresh token',
      operationId: 'logout',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///The logged-in user
  Future<chopper.Response<User>> getMe() {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _getMe();
  }

  ///The logged-in user
  @GET(path: '/api/v1/auth/me')
  Future<chopper.Response<User>> _getMe({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user',
      operationId: 'getMe',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Email a code to choose a new password, if the account exists and has an email address
  Future<chopper.Response> requestPasswordReset({required PasswordResetRequest? body}) {
    return _requestPasswordReset(body: body);
  }

  ///Email a code to choose a new password, if the account exists and has an email address
  @POST(path: '/api/v1/auth/password-reset', optionalBody: true)
  Future<chopper.Response> _requestPasswordReset({
    @Body() required PasswordResetRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Email a code to choose a new password, if the account exists and has an email address',
      operationId: 'requestPasswordReset',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Choose a new password with the code from a reset email
  Future<chopper.Response> resetPasswordWithCode({required PasswordResetCodeRequest? body}) {
    return _resetPasswordWithCode(body: body);
  }

  ///Choose a new password with the code from a reset email
  @POST(path: '/api/v1/auth/password-reset/code', optionalBody: true)
  Future<chopper.Response> _resetPasswordWithCode({
    @Body() required PasswordResetCodeRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose a new password with the code from a reset email',
      operationId: 'resetPasswordWithCode',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Exchange a refresh token for a new token pair
  Future<chopper.Response<TokenPair>> refresh({required RefreshRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _refresh(body: body);
  }

  ///Exchange a refresh token for a new token pair
  @POST(path: '/api/v1/auth/refresh', optionalBody: true)
  Future<chopper.Response<TokenPair>> _refresh({
    @Body() required RefreshRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Exchange a refresh token for a new token pair',
      operationId: 'refresh',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Start another session for the logged-in user, such as for a file provider on this device
  Future<chopper.Response<TokenPair>> startSession({required SessionRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _startSession(body: body);
  }

  ///Start another session for the logged-in user, such as for a file provider on this device
  @POST(path: '/api/v1/auth/sessions', optionalBody: true)
  Future<chopper.Response<TokenPair>> _startSession({
    @Body() required SessionRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Start another session for the logged-in user, such as for a file provider on this device',
      operationId: 'startSession',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Exchange the code from single sign-on for a token pair
  Future<chopper.Response<TokenPair>> exchangeSingleSignOnCode({required SsoTokenRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _exchangeSingleSignOnCode(body: body);
  }

  ///Exchange the code from single sign-on for a token pair
  @POST(path: '/api/v1/auth/sso/token', optionalBody: true)
  Future<chopper.Response<TokenPair>> _exchangeSingleSignOnCode({
    @Body() required SsoTokenRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Exchange the code from single sign-on for a token pair',
      operationId: 'exchangeSingleSignOnCode',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Open in a browser to sign in at a provider; ends on the redirect URI with a code for POST /auth/sso/token
  ///@param providerID
  ///@param redirect_uri Where the app waits for the result: polder://auth, a loopback address or the web app
  ///@param code_challenge PKCE S256 challenge of a verifier the app keeps
  ///@param device_name Name of the device the session is for
  Future<chopper.Response> startSingleSignOn({
    required String? providerID,
    required String? redirectUri,
    required String? codeChallenge,
    String? deviceName,
  }) {
    return _startSingleSignOn(
      providerID: providerID,
      redirectUri: redirectUri,
      codeChallenge: codeChallenge,
      deviceName: deviceName,
    );
  }

  ///Open in a browser to sign in at a provider; ends on the redirect URI with a code for POST /auth/sso/token
  ///@param providerID
  ///@param redirect_uri Where the app waits for the result: polder://auth, a loopback address or the web app
  ///@param code_challenge PKCE S256 challenge of a verifier the app keeps
  ///@param device_name Name of the device the session is for
  @GET(path: '/api/v1/auth/sso/{providerID}/authorize')
  Future<chopper.Response> _startSingleSignOn({
    @Path('providerID') required String? providerID,
    @Query('redirect_uri') required String? redirectUri,
    @Query('code_challenge') required String? codeChallenge,
    @Query('device_name') String? deviceName,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary:
          'Open in a browser to sign in at a provider; ends on the redirect URI with a code for POST /auth/sso/token',
      operationId: 'startSingleSignOn',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Where the provider sends the browser back to; redirects to the app
  ///@param providerID
  ///@param code
  ///@param state
  ///@param error
  Future<chopper.Response> finishSingleSignOn({
    required String? providerID,
    String? code,
    String? state,
    String? error,
  }) {
    return _finishSingleSignOn(providerID: providerID, code: code, state: state, error: error);
  }

  ///Where the provider sends the browser back to; redirects to the app
  ///@param providerID
  ///@param code
  ///@param state
  ///@param error
  @GET(path: '/api/v1/auth/sso/{providerID}/callback')
  Future<chopper.Response> _finishSingleSignOn({
    @Path('providerID') required String? providerID,
    @Query('code') String? code,
    @Query('state') String? state,
    @Query('error') String? error,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Where the provider sends the browser back to; redirects to the app',
      operationId: 'finishSingleSignOn',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///Finish logging in with a code from the authenticator app or a recovery code
  Future<chopper.Response<TokenPair>> verifyTwoFactor({required SecondFactorRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _verifyTwoFactor(body: body);
  }

  ///Finish logging in with a code from the authenticator app or a recovery code
  @POST(path: '/api/v1/auth/two-factor', optionalBody: true)
  Future<chopper.Response<TokenPair>> _verifyTwoFactor({
    @Body() required SecondFactorRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Finish logging in with a code from the authenticator app or a recovery code',
      operationId: 'verifyTwoFactor',
      consumes: [],
      produces: [],
      security: [],
      tags: ["auth"],
      deprecated: false,
    ),
  });

  ///How the apps present this server, shown before logging in
  Future<chopper.Response<Branding>> getBranding() {
    generatedMapping.putIfAbsent(Branding, () => Branding.fromJsonFactory);

    return _getBranding();
  }

  ///How the apps present this server, shown before logging in
  @GET(path: '/api/v1/branding')
  Future<chopper.Response<Branding>> _getBranding({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'How the apps present this server, shown before logging in',
      operationId: 'getBranding',
      consumes: [],
      produces: [],
      security: [],
      tags: ["branding"],
      deprecated: false,
    ),
  });

  ///One of the login screen's backgrounds
  ///@param imageID
  Future<chopper.Response<String>> getBrandingBackground({required String? imageID}) {
    return _getBrandingBackground(imageID: imageID);
  }

  ///One of the login screen's backgrounds
  ///@param imageID
  @GET(path: '/api/v1/branding/backgrounds/{imageID}')
  Future<chopper.Response<String>> _getBrandingBackground({
    @Path('imageID') required String? imageID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'One of the login screen\'s backgrounds',
      operationId: 'getBrandingBackground',
      consumes: [],
      produces: [],
      security: [],
      tags: ["branding"],
      deprecated: false,
    ),
  });

  ///The server's icon
  ///@param imageID
  Future<chopper.Response<String>> getBrandingIcon({required String? imageID}) {
    return _getBrandingIcon(imageID: imageID);
  }

  ///The server's icon
  ///@param imageID
  @GET(path: '/api/v1/branding/icon/{imageID}')
  Future<chopper.Response<String>> _getBrandingIcon({
    @Path('imageID') required String? imageID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The server\'s icon',
      operationId: 'getBrandingIcon',
      consumes: [],
      produces: [],
      security: [],
      tags: ["branding"],
      deprecated: false,
    ),
  });

  ///The calendars the logged-in user owns or that are shared with them
  Future<chopper.Response<List<Calendar>>> listCalendars() {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _listCalendars();
  }

  ///The calendars the logged-in user owns or that are shared with them
  @GET(path: '/api/v1/calendars')
  Future<chopper.Response<List<Calendar>>> _listCalendars({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The calendars the logged-in user owns or that are shared with them',
      operationId: 'listCalendars',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Create a calendar
  Future<chopper.Response<Calendar>> createCalendar({required NewCalendar? body}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _createCalendar(body: body);
  }

  ///Create a calendar
  @POST(path: '/api/v1/calendars', optionalBody: true)
  Future<chopper.Response<Calendar>> _createCalendar({
    @Body() required NewCalendar? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a calendar',
      operationId: 'createCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///How to connect calendar apps over CalDAV
  Future<chopper.Response<CalDAVInfo>> getCalDAVInfo() {
    generatedMapping.putIfAbsent(CalDAVInfo, () => CalDAVInfo.fromJsonFactory);

    return _getCalDAVInfo();
  }

  ///How to connect calendar apps over CalDAV
  @GET(path: '/api/v1/calendars/caldav')
  Future<chopper.Response<CalDAVInfo>> _getCalDAVInfo({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'How to connect calendar apps over CalDAV',
      operationId: 'getCalDAVInfo',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Every occurrence of the user's events in a time window, with repeating events expanded
  ///@param from Start of the window, RFC 3339
  ///@param to End of the window, RFC 3339; at most 366 days after from
  ///@param calendarIds Calendars to include; all visible calendars when empty
  Future<chopper.Response<List<Event>>> listCalendarEvents({
    required DateTime? from,
    required DateTime? to,
    List<int>? calendarIds,
  }) {
    generatedMapping.putIfAbsent(Event, () => Event.fromJsonFactory);

    return _listCalendarEvents(from: from, to: to, calendarIds: calendarIds);
  }

  ///Every occurrence of the user's events in a time window, with repeating events expanded
  ///@param from Start of the window, RFC 3339
  ///@param to End of the window, RFC 3339; at most 366 days after from
  ///@param calendarIds Calendars to include; all visible calendars when empty
  @GET(path: '/api/v1/calendars/events')
  Future<chopper.Response<List<Event>>> _listCalendarEvents({
    @Query('from') required DateTime? from,
    @Query('to') required DateTime? to,
    @Query('calendarIds') List<int>? calendarIds,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Every occurrence of the user\'s events in a time window, with repeating events expanded',
      operationId: 'listCalendarEvents',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///When other people on this server are busy
  ///@param userIds The people to look up
  ///@param from
  ///@param to
  Future<chopper.Response<List<UserBusy>>> getFreeBusy({
    required List<int>? userIds,
    required DateTime? from,
    required DateTime? to,
  }) {
    generatedMapping.putIfAbsent(UserBusy, () => UserBusy.fromJsonFactory);

    return _getFreeBusy(userIds: userIds, from: from, to: to);
  }

  ///When other people on this server are busy
  ///@param userIds The people to look up
  ///@param from
  ///@param to
  @GET(path: '/api/v1/calendars/freebusy')
  Future<chopper.Response<List<UserBusy>>> _getFreeBusy({
    @Query('userIds') required List<int>? userIds,
    @Query('from') required DateTime? from,
    @Query('to') required DateTime? to,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'When other people on this server are busy',
      operationId: 'getFreeBusy',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Invitations, answers and cancellations the user received
  Future<chopper.Response<List<InboxItem>>> listCalendarInbox() {
    generatedMapping.putIfAbsent(InboxItem, () => InboxItem.fromJsonFactory);

    return _listCalendarInbox();
  }

  ///Invitations, answers and cancellations the user received
  @GET(path: '/api/v1/calendars/inbox')
  Future<chopper.Response<List<InboxItem>>> _listCalendarInbox({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Invitations, answers and cancellations the user received',
      operationId: 'listCalendarInbox',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Remove a message from the calendar inbox
  ///@param uri
  Future<chopper.Response> deleteCalendarInboxItem({required String? uri}) {
    return _deleteCalendarInboxItem(uri: uri);
  }

  ///Remove a message from the calendar inbox
  ///@param uri
  @DELETE(path: '/api/v1/calendars/inbox/{uri}')
  Future<chopper.Response> _deleteCalendarInboxItem({
    @Path('uri') required String? uri,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove a message from the calendar inbox',
      operationId: 'deleteCalendarInboxItem',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Follow an ICS feed from another service as a read-only calendar
  Future<chopper.Response<Calendar>> subscribeCalendar({required NewSubscription? body}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _subscribeCalendar(body: body);
  }

  ///Follow an ICS feed from another service as a read-only calendar
  @POST(path: '/api/v1/calendars/subscriptions', optionalBody: true)
  Future<chopper.Response<Calendar>> _subscribeCalendar({
    @Body() required NewSubscription? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Follow an ICS feed from another service as a read-only calendar',
      operationId: 'subscribeCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Delete an own calendar with its events, or leave a calendar shared with the user
  ///@param calendarID
  Future<chopper.Response> deleteCalendar({required int? calendarID}) {
    return _deleteCalendar(calendarID: calendarID);
  }

  ///Delete an own calendar with its events, or leave a calendar shared with the user
  ///@param calendarID
  @DELETE(path: '/api/v1/calendars/{calendarID}')
  Future<chopper.Response> _deleteCalendar({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete an own calendar with its events, or leave a calendar shared with the user',
      operationId: 'deleteCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///One calendar
  ///@param calendarID
  Future<chopper.Response<Calendar>> getCalendar({required int? calendarID}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _getCalendar(calendarID: calendarID);
  }

  ///One calendar
  ///@param calendarID
  @GET(path: '/api/v1/calendars/{calendarID}')
  Future<chopper.Response<Calendar>> _getCalendar({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'One calendar',
      operationId: 'getCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Change a calendar; on a shared calendar only the user's own name, color, order, visibility and reminders change
  ///@param calendarID
  Future<chopper.Response<Calendar>> updateCalendar({required int? calendarID, required CalendarChange? body}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _updateCalendar(calendarID: calendarID, body: body);
  }

  ///Change a calendar; on a shared calendar only the user's own name, color, order, visibility and reminders change
  ///@param calendarID
  @PATCH(path: '/api/v1/calendars/{calendarID}', optionalBody: true)
  Future<chopper.Response<Calendar>> _updateCalendar({
    @Path('calendarID') required int? calendarID,
    @Body() required CalendarChange? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change a calendar; on a shared calendar only the user\'s own name, color, order, visibility and reminders change',
      operationId: 'updateCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Make a calendar the one invitations land in
  ///@param calendarID
  Future<chopper.Response<Calendar>> setDefaultCalendar({required int? calendarID}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _setDefaultCalendar(calendarID: calendarID);
  }

  ///Make a calendar the one invitations land in
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/default', optionalBody: true)
  Future<chopper.Response<Calendar>> _setDefaultCalendar({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Make a calendar the one invitations land in',
      operationId: 'setDefaultCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Create an event; attendees get an invitation
  ///@param calendarID
  Future<chopper.Response<EventDetails>> createCalendarEvent({required int? calendarID, required EventInput? body}) {
    generatedMapping.putIfAbsent(EventDetails, () => EventDetails.fromJsonFactory);

    return _createCalendarEvent(calendarID: calendarID, body: body);
  }

  ///Create an event; attendees get an invitation
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/events', optionalBody: true)
  Future<chopper.Response<EventDetails>> _createCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Body() required EventInput? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create an event; attendees get an invitation',
      operationId: 'createCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Delete an event, one occurrence of it, or it from one occurrence on
  ///@param calendarID
  ///@param eventID
  ///@param scope
  ///@param recurrenceId
  ///@param If-Match
  Future<chopper.Response> deleteCalendarEvent({
    required int? calendarID,
    required int? eventID,
    enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope? scope,
    String? recurrenceId,
    String? ifMatch,
  }) {
    return _deleteCalendarEvent(
      calendarID: calendarID,
      eventID: eventID,
      scope: scope?.value?.toString(),
      recurrenceId: recurrenceId,
      ifMatch: ifMatch?.toString(),
    );
  }

  ///Delete an event, one occurrence of it, or it from one occurrence on
  ///@param calendarID
  ///@param eventID
  ///@param scope
  ///@param recurrenceId
  ///@param If-Match
  @DELETE(path: '/api/v1/calendars/{calendarID}/events/{eventID}')
  Future<chopper.Response> _deleteCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Path('eventID') required int? eventID,
    @Query('scope') String? scope,
    @Query('recurrenceId') String? recurrenceId,
    @Header('If-Match') String? ifMatch,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete an event, one occurrence of it, or it from one occurrence on',
      operationId: 'deleteCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///One event with its changed occurrences
  ///@param calendarID
  ///@param eventID
  Future<chopper.Response<EventDetails>> getCalendarEvent({required int? calendarID, required int? eventID}) {
    generatedMapping.putIfAbsent(EventDetails, () => EventDetails.fromJsonFactory);

    return _getCalendarEvent(calendarID: calendarID, eventID: eventID);
  }

  ///One event with its changed occurrences
  ///@param calendarID
  ///@param eventID
  @GET(path: '/api/v1/calendars/{calendarID}/events/{eventID}')
  Future<chopper.Response<EventDetails>> _getCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Path('eventID') required int? eventID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'One event with its changed occurrences',
      operationId: 'getCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Change an event, one occurrence of it, or it from one occurrence on
  ///@param calendarID
  ///@param eventID
  ///@param scope For repeating events: this occurrence, this and following, or all (default)
  ///@param recurrenceId The occurrence to change, from an event's recurrenceId
  ///@param If-Match The event's etag, to refuse the change if someone else changed it first
  Future<chopper.Response<EventDetails>> updateCalendarEvent({
    required int? calendarID,
    required int? eventID,
    enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope? scope,
    String? recurrenceId,
    String? ifMatch,
    required EventInput? body,
  }) {
    generatedMapping.putIfAbsent(EventDetails, () => EventDetails.fromJsonFactory);

    return _updateCalendarEvent(
      calendarID: calendarID,
      eventID: eventID,
      scope: scope?.value?.toString(),
      recurrenceId: recurrenceId,
      ifMatch: ifMatch?.toString(),
      body: body,
    );
  }

  ///Change an event, one occurrence of it, or it from one occurrence on
  ///@param calendarID
  ///@param eventID
  ///@param scope For repeating events: this occurrence, this and following, or all (default)
  ///@param recurrenceId The occurrence to change, from an event's recurrenceId
  ///@param If-Match The event's etag, to refuse the change if someone else changed it first
  @PUT(path: '/api/v1/calendars/{calendarID}/events/{eventID}', optionalBody: true)
  Future<chopper.Response<EventDetails>> _updateCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Path('eventID') required int? eventID,
    @Query('scope') String? scope,
    @Query('recurrenceId') String? recurrenceId,
    @Header('If-Match') String? ifMatch,
    @Body() required EventInput? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change an event, one occurrence of it, or it from one occurrence on',
      operationId: 'updateCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Move an event to another calendar
  ///@param calendarID
  ///@param eventID
  Future<chopper.Response<EventDetails>> moveCalendarEvent({
    required int? calendarID,
    required int? eventID,
    required MoveEventInputBody? body,
  }) {
    generatedMapping.putIfAbsent(EventDetails, () => EventDetails.fromJsonFactory);

    return _moveCalendarEvent(calendarID: calendarID, eventID: eventID, body: body);
  }

  ///Move an event to another calendar
  ///@param calendarID
  ///@param eventID
  @POST(path: '/api/v1/calendars/{calendarID}/events/{eventID}/move', optionalBody: true)
  Future<chopper.Response<EventDetails>> _moveCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Path('eventID') required int? eventID,
    @Body() required MoveEventInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Move an event to another calendar',
      operationId: 'moveCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Answer an invitation; the organizer is told
  ///@param calendarID
  ///@param eventID
  Future<chopper.Response<EventDetails>> respondToCalendarEvent({
    required int? calendarID,
    required int? eventID,
    required RsvpEventInputBody? body,
  }) {
    generatedMapping.putIfAbsent(EventDetails, () => EventDetails.fromJsonFactory);

    return _respondToCalendarEvent(calendarID: calendarID, eventID: eventID, body: body);
  }

  ///Answer an invitation; the organizer is told
  ///@param calendarID
  ///@param eventID
  @POST(path: '/api/v1/calendars/{calendarID}/events/{eventID}/rsvp', optionalBody: true)
  Future<chopper.Response<EventDetails>> _respondToCalendarEvent({
    @Path('calendarID') required int? calendarID,
    @Path('eventID') required int? eventID,
    @Body() required RsvpEventInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Answer an invitation; the organizer is told',
      operationId: 'respondToCalendarEvent',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Download a calendar as an .ics file
  ///@param calendarID
  Future<chopper.Response<String>> exportCalendar({required int? calendarID}) {
    return _exportCalendar(calendarID: calendarID);
  }

  ///Download a calendar as an .ics file
  ///@param calendarID
  @GET(path: '/api/v1/calendars/{calendarID}/export')
  Future<chopper.Response<String>> _exportCalendar({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a calendar as an .ics file',
      operationId: 'exportCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///The secret addresses other apps can subscribe to
  ///@param calendarID
  Future<chopper.Response<List<Feed>>> listCalendarFeeds({required int? calendarID}) {
    generatedMapping.putIfAbsent(Feed, () => Feed.fromJsonFactory);

    return _listCalendarFeeds(calendarID: calendarID);
  }

  ///The secret addresses other apps can subscribe to
  ///@param calendarID
  @GET(path: '/api/v1/calendars/{calendarID}/feeds')
  Future<chopper.Response<List<Feed>>> _listCalendarFeeds({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The secret addresses other apps can subscribe to',
      operationId: 'listCalendarFeeds',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Create a secret address for subscribing from other apps; the address is returned once
  ///@param calendarID
  Future<chopper.Response<Feed>> createCalendarFeed({required int? calendarID, required NewFeed? body}) {
    generatedMapping.putIfAbsent(Feed, () => Feed.fromJsonFactory);

    return _createCalendarFeed(calendarID: calendarID, body: body);
  }

  ///Create a secret address for subscribing from other apps; the address is returned once
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/feeds', optionalBody: true)
  Future<chopper.Response<Feed>> _createCalendarFeed({
    @Path('calendarID') required int? calendarID,
    @Body() required NewFeed? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a secret address for subscribing from other apps; the address is returned once',
      operationId: 'createCalendarFeed',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Revoke a secret address; it stops working at once
  ///@param calendarID
  ///@param feedID
  Future<chopper.Response> deleteCalendarFeed({required int? calendarID, required int? feedID}) {
    return _deleteCalendarFeed(calendarID: calendarID, feedID: feedID);
  }

  ///Revoke a secret address; it stops working at once
  ///@param calendarID
  ///@param feedID
  @DELETE(path: '/api/v1/calendars/{calendarID}/feeds/{feedID}')
  Future<chopper.Response> _deleteCalendarFeed({
    @Path('calendarID') required int? calendarID,
    @Path('feedID') required int? feedID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Revoke a secret address; it stops working at once',
      operationId: 'deleteCalendarFeed',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Add the events of an .ics file, or of every .ics file in a .zip such as a Google Calendar export; events with a known UID are replaced
  ///@param calendarID
  Future<chopper.Response<ImportResult>> importCalendar({required int? calendarID, required Object? body}) {
    generatedMapping.putIfAbsent(ImportResult, () => ImportResult.fromJsonFactory);

    return _importCalendar(calendarID: calendarID, body: body);
  }

  ///Add the events of an .ics file, or of every .ics file in a .zip such as a Google Calendar export; events with a known UID are replaced
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/import', optionalBody: true)
  Future<chopper.Response<ImportResult>> _importCalendar({
    @Path('calendarID') required int? calendarID,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Add the events of an .ics file, or of every .ics file in a .zip such as a Google Calendar export; events with a known UID are replaced',
      operationId: 'importCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Fetch a subscribed feed now
  ///@param calendarID
  Future<chopper.Response<Calendar>> refreshCalendar({required int? calendarID}) {
    generatedMapping.putIfAbsent(Calendar, () => Calendar.fromJsonFactory);

    return _refreshCalendar(calendarID: calendarID);
  }

  ///Fetch a subscribed feed now
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/refresh', optionalBody: true)
  Future<chopper.Response<Calendar>> _refreshCalendar({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Fetch a subscribed feed now',
      operationId: 'refreshCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Who an own calendar is shared with
  ///@param calendarID
  Future<chopper.Response<List<CalendarShare>>> listCalendarShares({required int? calendarID}) {
    generatedMapping.putIfAbsent(CalendarShare, () => CalendarShare.fromJsonFactory);

    return _listCalendarShares(calendarID: calendarID);
  }

  ///Who an own calendar is shared with
  ///@param calendarID
  @GET(path: '/api/v1/calendars/{calendarID}/shares')
  Future<chopper.Response<List<CalendarShare>>> _listCalendarShares({
    @Path('calendarID') required int? calendarID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Who an own calendar is shared with',
      operationId: 'listCalendarShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Share an own calendar with a user or a group
  ///@param calendarID
  Future<chopper.Response<CalendarShare>> shareCalendar({required int? calendarID, required NewCalendarShare? body}) {
    generatedMapping.putIfAbsent(CalendarShare, () => CalendarShare.fromJsonFactory);

    return _shareCalendar(calendarID: calendarID, body: body);
  }

  ///Share an own calendar with a user or a group
  ///@param calendarID
  @POST(path: '/api/v1/calendars/{calendarID}/shares', optionalBody: true)
  Future<chopper.Response<CalendarShare>> _shareCalendar({
    @Path('calendarID') required int? calendarID,
    @Body() required NewCalendarShare? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Share an own calendar with a user or a group',
      operationId: 'shareCalendar',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Stop sharing a calendar with someone
  ///@param calendarID
  ///@param shareID
  Future<chopper.Response> removeCalendarShare({required int? calendarID, required int? shareID}) {
    return _removeCalendarShare(calendarID: calendarID, shareID: shareID);
  }

  ///Stop sharing a calendar with someone
  ///@param calendarID
  ///@param shareID
  @DELETE(path: '/api/v1/calendars/{calendarID}/shares/{shareID}')
  Future<chopper.Response> _removeCalendarShare({
    @Path('calendarID') required int? calendarID,
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Stop sharing a calendar with someone',
      operationId: 'removeCalendarShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Change what a share allows
  ///@param calendarID
  ///@param shareID
  Future<chopper.Response<CalendarShare>> updateCalendarShare({
    required int? calendarID,
    required int? shareID,
    required UpdateCalendarShareInputBody? body,
  }) {
    generatedMapping.putIfAbsent(CalendarShare, () => CalendarShare.fromJsonFactory);

    return _updateCalendarShare(calendarID: calendarID, shareID: shareID, body: body);
  }

  ///Change what a share allows
  ///@param calendarID
  ///@param shareID
  @PATCH(path: '/api/v1/calendars/{calendarID}/shares/{shareID}', optionalBody: true)
  Future<chopper.Response<CalendarShare>> _updateCalendarShare({
    @Path('calendarID') required int? calendarID,
    @Path('shareID') required int? shareID,
    @Body() required UpdateCalendarShareInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change what a share allows',
      operationId: 'updateCalendarShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["calendars"],
      deprecated: false,
    ),
  });

  ///Find users and groups to share with
  ///@param q Part of a username, name or group name; empty lists the first matches
  Future<chopper.Response<DirectoryResponse>> searchDirectory({String? q}) {
    generatedMapping.putIfAbsent(DirectoryResponse, () => DirectoryResponse.fromJsonFactory);

    return _searchDirectory(q: q);
  }

  ///Find users and groups to share with
  ///@param q Part of a username, name or group name; empty lists the first matches
  @GET(path: '/api/v1/directory')
  Future<chopper.Response<DirectoryResponse>> _searchDirectory({
    @Query('q') String? q,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Find users and groups to share with',
      operationId: 'searchDirectory',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["directory"],
      deprecated: false,
    ),
  });

  ///Live activity over a WebSocket
  Future<chopper.Response> events() {
    return _events();
  }

  ///Live activity over a WebSocket
  @GET(path: '/api/v1/events')
  Future<chopper.Response> _events({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: 'Open a WebSocket here and send an `auth` message within 10 seconds, and again whenever the token is renewed. The server answers `ready` and a `snapshot` of the transfers in progress. Administrators can `subscribe` to other users; every subscribe is answered with a new snapshot, and your own events always arrive. Messages are described by the ClientMessage and EventMessage schemas. The connection closes with code 4401 when authentication fails or the token expires without renewal.',
      summary: 'Live activity over a WebSocket',
      operationId: 'events',
      consumes: [],
      produces: [],
      security: [],
      tags: ["events"],
      deprecated: false,
    ),
  });

  ///People on other servers who exchanged an invite with the logged-in user
  Future<chopper.Response<List<Contact>>> listFederationContacts() {
    generatedMapping.putIfAbsent(Contact, () => Contact.fromJsonFactory);

    return _listFederationContacts();
  }

  ///People on other servers who exchanged an invite with the logged-in user
  @GET(path: '/api/v1/federation/contacts')
  Future<chopper.Response<List<Contact>>> _listFederationContacts({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'People on other servers who exchanged an invite with the logged-in user',
      operationId: 'listFederationContacts',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Remove a contact
  ///@param id
  Future<chopper.Response> removeFederationContact({required int? id}) {
    return _removeFederationContact(id: id);
  }

  ///Remove a contact
  ///@param id
  @DELETE(path: '/api/v1/federation/contacts/{id}')
  Future<chopper.Response> _removeFederationContact({
    @Path('id') required int? id,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove a contact',
      operationId: 'removeFederationContact',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///The logged-in user's open invites for people on other servers
  Future<chopper.Response<List<Invite>>> listFederationInvites() {
    generatedMapping.putIfAbsent(Invite, () => Invite.fromJsonFactory);

    return _listFederationInvites();
  }

  ///The logged-in user's open invites for people on other servers
  @GET(path: '/api/v1/federation/invites')
  Future<chopper.Response<List<Invite>>> _listFederationInvites({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user\'s open invites for people on other servers',
      operationId: 'listFederationInvites',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Create an invite token that someone on another server can accept
  Future<chopper.Response<Invite>> createFederationInvite() {
    generatedMapping.putIfAbsent(Invite, () => Invite.fromJsonFactory);

    return _createFederationInvite();
  }

  ///Create an invite token that someone on another server can accept
  @POST(path: '/api/v1/federation/invites', optionalBody: true)
  Future<chopper.Response<Invite>> _createFederationInvite({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create an invite token that someone on another server can accept',
      operationId: 'createFederationInvite',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Accept an invite from someone on a trusted server; they become a contact
  Future<chopper.Response<Contact>> acceptFederationInvite({required AcceptInviteRequest? body}) {
    generatedMapping.putIfAbsent(Contact, () => Contact.fromJsonFactory);

    return _acceptFederationInvite(body: body);
  }

  ///Accept an invite from someone on a trusted server; they become a contact
  @POST(path: '/api/v1/federation/invites/accept', optionalBody: true)
  Future<chopper.Response<Contact>> _acceptFederationInvite({
    @Body() required AcceptInviteRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Accept an invite from someone on a trusted server; they become a contact',
      operationId: 'acceptFederationInvite',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Revoke an open invite
  ///@param id
  Future<chopper.Response> revokeFederationInvite({required int? id}) {
    return _revokeFederationInvite(id: id);
  }

  ///Revoke an open invite
  ///@param id
  @DELETE(path: '/api/v1/federation/invites/{id}')
  Future<chopper.Response> _revokeFederationInvite({
    @Path('id') required int? id,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Revoke an open invite',
      operationId: 'revokeFederationInvite',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///What people on other servers share with the logged-in user
  Future<chopper.Response<List<IncomingFederatedShare>>> listIncomingFederatedShares() {
    generatedMapping.putIfAbsent(IncomingFederatedShare, () => IncomingFederatedShare.fromJsonFactory);

    return _listIncomingFederatedShares();
  }

  ///What people on other servers share with the logged-in user
  @GET(path: '/api/v1/federation/shares/incoming')
  Future<chopper.Response<List<IncomingFederatedShare>>> _listIncomingFederatedShares({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What people on other servers share with the logged-in user',
      operationId: 'listIncomingFederatedShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Decline or remove a share from another server
  ///@param shareID
  Future<chopper.Response> removeIncomingFederatedShare({required int? shareID}) {
    return _removeIncomingFederatedShare(shareID: shareID);
  }

  ///Decline or remove a share from another server
  ///@param shareID
  @DELETE(path: '/api/v1/federation/shares/incoming/{shareID}')
  Future<chopper.Response> _removeIncomingFederatedShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Decline or remove a share from another server',
      operationId: 'removeIncomingFederatedShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Accept a share from another server
  ///@param shareID
  Future<chopper.Response<IncomingFederatedShare>> acceptFederatedShare({required int? shareID}) {
    generatedMapping.putIfAbsent(IncomingFederatedShare, () => IncomingFederatedShare.fromJsonFactory);

    return _acceptFederatedShare(shareID: shareID);
  }

  ///Accept a share from another server
  ///@param shareID
  @POST(path: '/api/v1/federation/shares/incoming/{shareID}/accept', optionalBody: true)
  Future<chopper.Response<IncomingFederatedShare>> _acceptFederatedShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Accept a share from another server',
      operationId: 'acceptFederatedShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Download a file inside a share from another server; supports Range
  ///@param shareID
  ///@param path Path inside the share
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param If-None-Match
  Future<chopper.Response<Stream<List<int>>>> downloadFederatedShareFile({
    required int? shareID,
    String? path,
    String? range,
    String? ifNoneMatch,
  }) {
    return _downloadFederatedShareFile(
      shareID: shareID,
      path: path,
      range: range?.toString(),
      ifNoneMatch: ifNoneMatch?.toString(),
    );
  }

  ///Download a file inside a share from another server; supports Range
  ///@param shareID
  ///@param path Path inside the share
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param If-None-Match
  @GET(path: '/api/v1/federation/shares/incoming/{shareID}/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadFederatedShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @Header('Range') String? range,
    @Header('If-None-Match') String? ifNoneMatch,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a file inside a share from another server; supports Range',
      operationId: 'downloadFederatedShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Upload a file into a share from another server that allows changes
  ///@param shareID
  ///@param path Where to store the file inside the share
  ///@param mustNotExist Fail instead of replacing an existing file
  Future<chopper.Response> uploadFederatedShareFile({
    required int? shareID,
    String? path,
    bool? mustNotExist,
    required Object? body,
  }) {
    return _uploadFederatedShareFile(shareID: shareID, path: path, mustNotExist: mustNotExist, body: body);
  }

  ///Upload a file into a share from another server that allows changes
  ///@param shareID
  ///@param path Where to store the file inside the share
  ///@param mustNotExist Fail instead of replacing an existing file
  @PUT(path: '/api/v1/federation/shares/incoming/{shareID}/content', optionalBody: true)
  Future<chopper.Response> _uploadFederatedShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @Query('mustNotExist') bool? mustNotExist,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Upload a file into a share from another server that allows changes',
      operationId: 'uploadFederatedShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Copy inside a share from another server
  ///@param shareID
  Future<chopper.Response> copyFederatedShareFile({required int? shareID, required CopyRequest? body}) {
    return _copyFederatedShareFile(shareID: shareID, body: body);
  }

  ///Copy inside a share from another server
  ///@param shareID
  @POST(path: '/api/v1/federation/shares/incoming/{shareID}/copy', optionalBody: true)
  Future<chopper.Response> _copyFederatedShareFile({
    @Path('shareID') required int? shareID,
    @Body() required CopyRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Copy inside a share from another server',
      operationId: 'copyFederatedShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Delete inside a share from another server
  ///@param shareID
  ///@param path
  Future<chopper.Response> deleteFederatedShareFile({required int? shareID, String? path}) {
    return _deleteFederatedShareFile(shareID: shareID, path: path);
  }

  ///Delete inside a share from another server
  ///@param shareID
  ///@param path
  @DELETE(path: '/api/v1/federation/shares/incoming/{shareID}/files')
  Future<chopper.Response> _deleteFederatedShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete inside a share from another server',
      operationId: 'deleteFederatedShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///List a folder inside a share from another server
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  Future<chopper.Response<RemoteListResponse>> listFederatedShareFiles({required int? shareID, String? path}) {
    generatedMapping.putIfAbsent(RemoteListResponse, () => RemoteListResponse.fromJsonFactory);

    return _listFederatedShareFiles(shareID: shareID, path: path);
  }

  ///List a folder inside a share from another server
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  @GET(path: '/api/v1/federation/shares/incoming/{shareID}/list')
  Future<chopper.Response<RemoteListResponse>> _listFederatedShareFiles({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List a folder inside a share from another server',
      operationId: 'listFederatedShareFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Create a folder inside a share from another server
  ///@param shareID
  Future<chopper.Response> makeFederatedShareDirectory({required int? shareID, required PathRequest? body}) {
    return _makeFederatedShareDirectory(shareID: shareID, body: body);
  }

  ///Create a folder inside a share from another server
  ///@param shareID
  @POST(path: '/api/v1/federation/shares/incoming/{shareID}/mkdir', optionalBody: true)
  Future<chopper.Response> _makeFederatedShareDirectory({
    @Path('shareID') required int? shareID,
    @Body() required PathRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a folder inside a share from another server',
      operationId: 'makeFederatedShareDirectory',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Move or rename inside a share from another server
  ///@param shareID
  Future<chopper.Response> moveFederatedShareFile({required int? shareID, required CopyRequest? body}) {
    return _moveFederatedShareFile(shareID: shareID, body: body);
  }

  ///Move or rename inside a share from another server
  ///@param shareID
  @POST(path: '/api/v1/federation/shares/incoming/{shareID}/move', optionalBody: true)
  Future<chopper.Response> _moveFederatedShareFile({
    @Path('shareID') required int? shareID,
    @Body() required CopyRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Move or rename inside a share from another server',
      operationId: 'moveFederatedShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///What the logged-in user shares with people on other servers
  ///@param fileId Only shares of this file or folder; 0 for all
  Future<chopper.Response<List<OutgoingShare>>> listOutgoingFederatedShares({int? fileId}) {
    generatedMapping.putIfAbsent(OutgoingShare, () => OutgoingShare.fromJsonFactory);

    return _listOutgoingFederatedShares(fileId: fileId);
  }

  ///What the logged-in user shares with people on other servers
  ///@param fileId Only shares of this file or folder; 0 for all
  @GET(path: '/api/v1/federation/shares/outgoing')
  Future<chopper.Response<List<OutgoingShare>>> _listOutgoingFederatedShares({
    @Query('fileId') int? fileId,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What the logged-in user shares with people on other servers',
      operationId: 'listOutgoingFederatedShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Share a file or folder with someone on a trusted server
  Future<chopper.Response<OutgoingShare>> createFederatedShare({required NewOutgoingShare? body}) {
    generatedMapping.putIfAbsent(OutgoingShare, () => OutgoingShare.fromJsonFactory);

    return _createFederatedShare(body: body);
  }

  ///Share a file or folder with someone on a trusted server
  @POST(path: '/api/v1/federation/shares/outgoing', optionalBody: true)
  Future<chopper.Response<OutgoingShare>> _createFederatedShare({
    @Body() required NewOutgoingShare? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Share a file or folder with someone on a trusted server',
      operationId: 'createFederatedShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Stop sharing with a federated recipient; their access ends at once
  ///@param shareID
  Future<chopper.Response> deleteFederatedShare({required int? shareID}) {
    return _deleteFederatedShare(shareID: shareID);
  }

  ///Stop sharing with a federated recipient; their access ends at once
  ///@param shareID
  @DELETE(path: '/api/v1/federation/shares/outgoing/{shareID}')
  Future<chopper.Response> _deleteFederatedShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Stop sharing with a federated recipient; their access ends at once',
      operationId: 'deleteFederatedShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Change what a federated recipient may do
  ///@param shareID
  Future<chopper.Response<OutgoingShare>> updateFederatedShare({
    required int? shareID,
    required OutgoingShareChanges? body,
  }) {
    generatedMapping.putIfAbsent(OutgoingShare, () => OutgoingShare.fromJsonFactory);

    return _updateFederatedShare(shareID: shareID, body: body);
  }

  ///Change what a federated recipient may do
  ///@param shareID
  @PATCH(path: '/api/v1/federation/shares/outgoing/{shareID}', optionalBody: true)
  Future<chopper.Response<OutgoingShare>> _updateFederatedShare({
    @Path('shareID') required int? shareID,
    @Body() required OutgoingShareChanges? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change what a federated recipient may do',
      operationId: 'updateFederatedShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Whether federated sharing is available, and the logged-in user's cloud ID
  Future<chopper.Response<FederationStatus>> getFederationStatus() {
    generatedMapping.putIfAbsent(FederationStatus, () => FederationStatus.fromJsonFactory);

    return _getFederationStatus();
  }

  ///Whether federated sharing is available, and the logged-in user's cloud ID
  @GET(path: '/api/v1/federation/status')
  Future<chopper.Response<FederationStatus>> _getFederationStatus({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Whether federated sharing is available, and the logged-in user\'s cloud ID',
      operationId: 'getFederationStatus',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["federation"],
      deprecated: false,
    ),
  });

  ///Delete a file or directory
  ///@param path
  ///@param baseRev Revision the client last saw; -1 deletes whatever is there
  Future<chopper.Response> deleteFile({String? path, int? baseRev}) {
    return _deleteFile(path: path, baseRev: baseRev);
  }

  ///Delete a file or directory
  ///@param path
  ///@param baseRev Revision the client last saw; -1 deletes whatever is there
  @DELETE(path: '/api/v1/files')
  Future<chopper.Response> _deleteFile({
    @Query('path') String? path,
    @Query('baseRev') int? baseRev,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete a file or directory',
      operationId: 'deleteFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Download a file; supports Range and conditional requests
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param If-Match Fail with 412 unless the file still has this ETag
  ///@param If-None-Match Answer 304 if the file still has this ETag
  ///@param purpose Why the content is fetched: only download is recorded as activity, view and cache are not
  Future<chopper.Response<Stream<List<int>>>> downloadFile({
    String? v,
    String? path,
    String? range,
    String? ifMatch,
    String? ifNoneMatch,
    enums.ApiV1FilesContentGetPurpose? purpose,
  }) {
    return _downloadFile(
      v: v,
      path: path,
      range: range?.toString(),
      ifMatch: ifMatch?.toString(),
      ifNoneMatch: ifNoneMatch?.toString(),
      purpose: purpose?.value?.toString(),
    );
  }

  ///Download a file; supports Range and conditional requests
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param If-Match Fail with 412 unless the file still has this ETag
  ///@param If-None-Match Answer 304 if the file still has this ETag
  ///@param purpose Why the content is fetched: only download is recorded as activity, view and cache are not
  @GET(path: '/api/v1/files/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadFile({
    @Query('v') String? v,
    @Query('path') String? path,
    @Header('Range') String? range,
    @Header('If-Match') String? ifMatch,
    @Header('If-None-Match') String? ifNoneMatch,
    @Query('purpose') String? purpose,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a file; supports Range and conditional requests',
      operationId: 'downloadFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Upload a whole file as the request body
  ///@param path Where to store the file, such as /Photos/cat.jpg
  ///@param baseRev Revision this content replaces: 0 when the file must not exist yet, -1 to overwrite whatever is there
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Transfer-Id Any ID the client picks; live transfer events echo it back as clientId
  Future<chopper.Response<Entry>> uploadFile({
    String? path,
    int? baseRev,
    DateTime? mtime,
    String? xPolderTransferId,
    required Object? body,
  }) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _uploadFile(
      path: path,
      baseRev: baseRev,
      mtime: mtime,
      xPolderTransferId: xPolderTransferId?.toString(),
      body: body,
    );
  }

  ///Upload a whole file as the request body
  ///@param path Where to store the file, such as /Photos/cat.jpg
  ///@param baseRev Revision this content replaces: 0 when the file must not exist yet, -1 to overwrite whatever is there
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Transfer-Id Any ID the client picks; live transfer events echo it back as clientId
  @PUT(path: '/api/v1/files/content', optionalBody: true)
  Future<chopper.Response<Entry>> _uploadFile({
    @Query('path') String? path,
    @Query('baseRev') int? baseRev,
    @Query('mtime') DateTime? mtime,
    @Header('X-Polder-Transfer-Id') String? xPolderTransferId,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Upload a whole file as the request body',
      operationId: 'uploadFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Copy a file, or a directory with everything in it
  Future<chopper.Response<Entry>> copyFile({required CopyRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _copyFile(body: body);
  }

  ///Copy a file, or a directory with everything in it
  @POST(path: '/api/v1/files/copy', optionalBody: true)
  Future<chopper.Response<Entry>> _copyFile({
    @Body() required CopyRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Copy a file, or a directory with everything in it',
      operationId: 'copyFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///What a file links to and which files link to it
  ///@param id The file's id
  Future<chopper.Response<LinksResponse>> listFileLinks({int? id}) {
    generatedMapping.putIfAbsent(LinksResponse, () => LinksResponse.fromJsonFactory);

    return _listFileLinks(id: id);
  }

  ///What a file links to and which files link to it
  ///@param id The file's id
  @GET(path: '/api/v1/files/links')
  Future<chopper.Response<LinksResponse>> _listFileLinks({
    @Query('id') int? id,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What a file links to and which files link to it',
      operationId: 'listFileLinks',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///List a directory
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  Future<chopper.Response<ListResponse>> listFiles({String? path}) {
    generatedMapping.putIfAbsent(ListResponse, () => ListResponse.fromJsonFactory);

    return _listFiles(path: path);
  }

  ///List a directory
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  @GET(path: '/api/v1/files/list')
  Future<chopper.Response<ListResponse>> _listFiles({
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List a directory',
      operationId: 'listFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Create a directory
  Future<chopper.Response<Entry>> makeDirectory({required PathRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _makeDirectory(body: body);
  }

  ///Create a directory
  @POST(path: '/api/v1/files/mkdir', optionalBody: true)
  Future<chopper.Response<Entry>> _makeDirectory({
    @Body() required PathRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a directory',
      operationId: 'makeDirectory',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Move or rename a file or directory
  Future<chopper.Response<Entry>> moveFile({required MoveRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _moveFile(body: body);
  }

  ///Move or rename a file or directory
  @POST(path: '/api/v1/files/move', optionalBody: true)
  Future<chopper.Response<Entry>> _moveFile({
    @Body() required MoveRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Move or rename a file or directory',
      operationId: 'moveFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of an image, video or document
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path
  ///@param size Thumbnail width and height in pixels
  Future<chopper.Response<Stream<List<int>>>> previewFile({
    String? v,
    String? path,
    enums.ApiV1FilesPreviewGetSize? size,
  }) {
    return _previewFile(v: v, path: path, size: size?.value?.toString());
  }

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of an image, video or document
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path
  ///@param size Thumbnail width and height in pixels
  @GET(path: '/api/v1/files/preview')
  Future<chopper.Response<Stream<List<int>>>> _previewFile({
    @Query('v') String? v,
    @Query('path') String? path,
    @Query('size') String? size,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a thumbnail (JPEG, or PNG when it has transparency) of an image, video or document',
      operationId: 'previewFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Look files up by id, wherever they are now
  Future<chopper.Response<ResolveResponse>> resolveFiles({required ResolveRequest? body}) {
    generatedMapping.putIfAbsent(ResolveResponse, () => ResolveResponse.fromJsonFactory);

    return _resolveFiles(body: body);
  }

  ///Look files up by id, wherever they are now
  @POST(path: '/api/v1/files/resolve', optionalBody: true)
  Future<chopper.Response<ResolveResponse>> _resolveFiles({
    @Body() required ResolveRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Look files up by id, wherever they are now',
      operationId: 'resolveFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Get one file or directory
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  Future<chopper.Response<Entry>> statFile({String? path}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _statFile(path: path);
  }

  ///Get one file or directory
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  @GET(path: '/api/v1/files/stat')
  Future<chopper.Response<Entry>> _statFile({
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get one file or directory',
      operationId: 'statFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Get a ticket that lets a player without an Authorization header, such as a browser video element, read one file
  Future<chopper.Response<StreamTicket>> createStreamTicket({required PathRequest? body}) {
    generatedMapping.putIfAbsent(StreamTicket, () => StreamTicket.fromJsonFactory);

    return _createStreamTicket(body: body);
  }

  ///Get a ticket that lets a player without an Authorization header, such as a browser video element, read one file
  @POST(path: '/api/v1/files/stream-tickets', optionalBody: true)
  Future<chopper.Response<StreamTicket>> _createStreamTicket({
    @Body() required PathRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a ticket that lets a player without an Authorization header, such as a browser video element, read one file',
      operationId: 'createStreamTicket',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///List a file's earlier versions, newest first
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  Future<chopper.Response<VersionListing>> listFileVersions({String? path}) {
    generatedMapping.putIfAbsent(VersionListing, () => VersionListing.fromJsonFactory);

    return _listFileVersions(path: path);
  }

  ///List a file's earlier versions, newest first
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  @GET(path: '/api/v1/files/versions')
  Future<chopper.Response<VersionListing>> _listFileVersions({
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List a file\'s earlier versions, newest first',
      operationId: 'listFileVersions',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Delete one earlier version permanently
  ///@param versionID
  Future<chopper.Response> deleteFileVersion({required int? versionID}) {
    return _deleteFileVersion(versionID: versionID);
  }

  ///Delete one earlier version permanently
  ///@param versionID
  @DELETE(path: '/api/v1/files/versions/{versionID}')
  Future<chopper.Response> _deleteFileVersion({
    @Path('versionID') required int? versionID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete one earlier version permanently',
      operationId: 'deleteFileVersion',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Download an earlier version of a file
  ///@param versionID
  Future<chopper.Response<Stream<List<int>>>> downloadFileVersion({required int? versionID}) {
    return _downloadFileVersion(versionID: versionID);
  }

  ///Download an earlier version of a file
  ///@param versionID
  @GET(path: '/api/v1/files/versions/{versionID}/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadFileVersion({
    @Path('versionID') required int? versionID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download an earlier version of a file',
      operationId: 'downloadFileVersion',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of an earlier version
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param versionID
  ///@param size Thumbnail width and height in pixels
  Future<chopper.Response<Stream<List<int>>>> previewFileVersion({
    String? v,
    required int? versionID,
    enums.ApiV1FilesVersionsVersionIDPreviewGetSize? size,
  }) {
    return _previewFileVersion(v: v, versionID: versionID, size: size?.value?.toString());
  }

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of an earlier version
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param versionID
  ///@param size Thumbnail width and height in pixels
  @GET(path: '/api/v1/files/versions/{versionID}/preview')
  Future<chopper.Response<Stream<List<int>>>> _previewFileVersion({
    @Query('v') String? v,
    @Path('versionID') required int? versionID,
    @Query('size') String? size,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a thumbnail (JPEG, or PNG when it has transparency) of an earlier version',
      operationId: 'previewFileVersion',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Make an earlier version the current file; the current content is kept as a version
  ///@param versionID
  Future<chopper.Response<Entry>> restoreFileVersion({required int? versionID, required VersionRestoreRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _restoreFileVersion(versionID: versionID, body: body);
  }

  ///Make an earlier version the current file; the current content is kept as a version
  ///@param versionID
  @POST(path: '/api/v1/files/versions/{versionID}/restore', optionalBody: true)
  Future<chopper.Response<Entry>> _restoreFileVersion({
    @Path('versionID') required int? versionID,
    @Body() required VersionRestoreRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Make an earlier version the current file; the current content is kept as a version',
      operationId: 'restoreFileVersion',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["files"],
      deprecated: false,
    ),
  });

  ///Groups the logged-in user is in or created, or every group for administrators
  ///@param scope mine: groups the logged-in user is in or created; all: every group, for administrators
  Future<chopper.Response<List<Group>>> listGroups({enums.ApiV1GroupsGetScope? scope}) {
    generatedMapping.putIfAbsent(Group, () => Group.fromJsonFactory);

    return _listGroups(scope: scope?.value?.toString());
  }

  ///Groups the logged-in user is in or created, or every group for administrators
  ///@param scope mine: groups the logged-in user is in or created; all: every group, for administrators
  @GET(path: '/api/v1/groups')
  Future<chopper.Response<List<Group>>> _listGroups({
    @Query('scope') String? scope,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Groups the logged-in user is in or created, or every group for administrators',
      operationId: 'listGroups',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Create a group; the creator becomes its admin
  Future<chopper.Response<Group>> createGroup({required GroupNameRequest? body}) {
    generatedMapping.putIfAbsent(Group, () => Group.fromJsonFactory);

    return _createGroup(body: body);
  }

  ///Create a group; the creator becomes its admin
  @POST(path: '/api/v1/groups', optionalBody: true)
  Future<chopper.Response<Group>> _createGroup({
    @Body() required GroupNameRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a group; the creator becomes its admin',
      operationId: 'createGroup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Delete a group; what was shared with it is no longer shared
  ///@param groupID
  Future<chopper.Response> deleteGroup({required int? groupID}) {
    return _deleteGroup(groupID: groupID);
  }

  ///Delete a group; what was shared with it is no longer shared
  ///@param groupID
  @DELETE(path: '/api/v1/groups/{groupID}')
  Future<chopper.Response> _deleteGroup({
    @Path('groupID') required int? groupID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete a group; what was shared with it is no longer shared',
      operationId: 'deleteGroup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///A group and its members
  ///@param groupID
  Future<chopper.Response<GroupDetails>> getGroup({required int? groupID}) {
    generatedMapping.putIfAbsent(GroupDetails, () => GroupDetails.fromJsonFactory);

    return _getGroup(groupID: groupID);
  }

  ///A group and its members
  ///@param groupID
  @GET(path: '/api/v1/groups/{groupID}')
  Future<chopper.Response<GroupDetails>> _getGroup({
    @Path('groupID') required int? groupID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'A group and its members',
      operationId: 'getGroup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Rename a group; group admins only
  ///@param groupID
  Future<chopper.Response<Group>> renameGroup({required int? groupID, required GroupNameRequest? body}) {
    generatedMapping.putIfAbsent(Group, () => Group.fromJsonFactory);

    return _renameGroup(groupID: groupID, body: body);
  }

  ///Rename a group; group admins only
  ///@param groupID
  @PATCH(path: '/api/v1/groups/{groupID}', optionalBody: true)
  Future<chopper.Response<Group>> _renameGroup({
    @Path('groupID') required int? groupID,
    @Body() required GroupNameRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Rename a group; group admins only',
      operationId: 'renameGroup',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Add someone to a group; group admins only
  ///@param groupID
  Future<chopper.Response<GroupDetails>> addGroupMember({required int? groupID, required NewMember? body}) {
    generatedMapping.putIfAbsent(GroupDetails, () => GroupDetails.fromJsonFactory);

    return _addGroupMember(groupID: groupID, body: body);
  }

  ///Add someone to a group; group admins only
  ///@param groupID
  @POST(path: '/api/v1/groups/{groupID}/members', optionalBody: true)
  Future<chopper.Response<GroupDetails>> _addGroupMember({
    @Path('groupID') required int? groupID,
    @Body() required NewMember? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Add someone to a group; group admins only',
      operationId: 'addGroupMember',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Remove someone from a group, or leave it yourself
  ///@param groupID
  ///@param userID
  Future<chopper.Response> removeGroupMember({required int? groupID, required int? userID}) {
    return _removeGroupMember(groupID: groupID, userID: userID);
  }

  ///Remove someone from a group, or leave it yourself
  ///@param groupID
  ///@param userID
  @DELETE(path: '/api/v1/groups/{groupID}/members/{userID}')
  Future<chopper.Response> _removeGroupMember({
    @Path('groupID') required int? groupID,
    @Path('userID') required int? userID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove someone from a group, or leave it yourself',
      operationId: 'removeGroupMember',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Change a member's role; group admins only
  ///@param groupID
  ///@param userID
  Future<chopper.Response<GroupDetails>> setGroupMemberRole({
    required int? groupID,
    required int? userID,
    required RoleChange? body,
  }) {
    generatedMapping.putIfAbsent(GroupDetails, () => GroupDetails.fromJsonFactory);

    return _setGroupMemberRole(groupID: groupID, userID: userID, body: body);
  }

  ///Change a member's role; group admins only
  ///@param groupID
  ///@param userID
  @PATCH(path: '/api/v1/groups/{groupID}/members/{userID}', optionalBody: true)
  Future<chopper.Response<GroupDetails>> _setGroupMemberRole({
    @Path('groupID') required int? groupID,
    @Path('userID') required int? userID,
    @Body() required RoleChange? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change a member\'s role; group admins only',
      operationId: 'setGroupMemberRole',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///What is shared with a group
  ///@param groupID
  Future<chopper.Response<List<Share>>> listGroupShares({required int? groupID}) {
    generatedMapping.putIfAbsent(Share, () => Share.fromJsonFactory);

    return _listGroupShares(groupID: groupID);
  }

  ///What is shared with a group
  ///@param groupID
  @GET(path: '/api/v1/groups/{groupID}/shares')
  Future<chopper.Response<List<Share>>> _listGroupShares({
    @Path('groupID') required int? groupID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What is shared with a group',
      operationId: 'listGroupShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["groups"],
      deprecated: false,
    ),
  });

  ///Describe a web link with its title, summary and site, as the server sees it
  ///@param url The http or https link to describe
  Future<chopper.Response<LinkPreview>> getLinkPreview({required String? url}) {
    generatedMapping.putIfAbsent(LinkPreview, () => LinkPreview.fromJsonFactory);

    return _getLinkPreview(url: url);
  }

  ///Describe a web link with its title, summary and site, as the server sees it
  ///@param url The http or https link to describe
  @GET(path: '/api/v1/link-previews')
  Future<chopper.Response<LinkPreview>> _getLinkPreview({
    @Query('url') required String? url,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Describe a web link with its title, summary and site, as the server sees it',
      operationId: 'getLinkPreview',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["link-previews"],
      deprecated: false,
    ),
  });

  ///Get a web link's preview image or site icon, fetched by the server
  ///@param url The link whose preview image or icon to get
  ///@param kind The page's preview image, or the site's icon
  Future<chopper.Response<Stream<List<int>>>> getLinkPreviewImage({
    required String? url,
    enums.ApiV1LinkPreviewsImageGetKind? kind,
  }) {
    return _getLinkPreviewImage(url: url, kind: kind?.value?.toString());
  }

  ///Get a web link's preview image or site icon, fetched by the server
  ///@param url The link whose preview image or icon to get
  ///@param kind The page's preview image, or the site's icon
  @GET(path: '/api/v1/link-previews/image')
  Future<chopper.Response<Stream<List<int>>>> _getLinkPreviewImage({
    @Query('url') required String? url,
    @Query('kind') String? kind,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a web link\'s preview image or site icon, fetched by the server',
      operationId: 'getLinkPreviewImage',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["link-previews"],
      deprecated: false,
    ),
  });

  ///The logged-in user's share links
  ///@param fileId Only links to this file; 0 or absent for all
  Future<chopper.Response<List<ShareLink>>> listShareLinks({int? fileId}) {
    generatedMapping.putIfAbsent(ShareLink, () => ShareLink.fromJsonFactory);

    return _listShareLinks(fileId: fileId);
  }

  ///The logged-in user's share links
  ///@param fileId Only links to this file; 0 or absent for all
  @GET(path: '/api/v1/links')
  Future<chopper.Response<List<ShareLink>>> _listShareLinks({
    @Query('fileId') int? fileId,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user\'s share links',
      operationId: 'listShareLinks',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["links"],
      deprecated: false,
    ),
  });

  ///Create a share link to a file or folder
  Future<chopper.Response<ShareLink>> createShareLink({required NewShareLink? body}) {
    generatedMapping.putIfAbsent(ShareLink, () => ShareLink.fromJsonFactory);

    return _createShareLink(body: body);
  }

  ///Create a share link to a file or folder
  @POST(path: '/api/v1/links', optionalBody: true)
  Future<chopper.Response<ShareLink>> _createShareLink({
    @Body() required NewShareLink? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a share link to a file or folder',
      operationId: 'createShareLink',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["links"],
      deprecated: false,
    ),
  });

  ///Find where a share link's item is for the logged-in user: their own file or inside a share
  ///@param code
  Future<chopper.Response<LinkMatch>> matchShareLink({required String? code}) {
    generatedMapping.putIfAbsent(LinkMatch, () => LinkMatch.fromJsonFactory);

    return _matchShareLink(code: code);
  }

  ///Find where a share link's item is for the logged-in user: their own file or inside a share
  ///@param code
  @GET(path: '/api/v1/links/match/{code}')
  Future<chopper.Response<LinkMatch>> _matchShareLink({
    @Path('code') required String? code,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Find where a share link\'s item is for the logged-in user: their own file or inside a share',
      operationId: 'matchShareLink',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["links"],
      deprecated: false,
    ),
  });

  ///Delete a share link; it stops working at once
  ///@param linkID
  Future<chopper.Response> deleteShareLink({required int? linkID}) {
    return _deleteShareLink(linkID: linkID);
  }

  ///Delete a share link; it stops working at once
  ///@param linkID
  @DELETE(path: '/api/v1/links/{linkID}')
  Future<chopper.Response> _deleteShareLink({
    @Path('linkID') required int? linkID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete a share link; it stops working at once',
      operationId: 'deleteShareLink',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["links"],
      deprecated: false,
    ),
  });

  ///Change a share link's access, password or expiry
  ///@param linkID
  Future<chopper.Response<ShareLink>> updateShareLink({required int? linkID, required LinkChanges? body}) {
    generatedMapping.putIfAbsent(ShareLink, () => ShareLink.fromJsonFactory);

    return _updateShareLink(linkID: linkID, body: body);
  }

  ///Change a share link's access, password or expiry
  ///@param linkID
  @PATCH(path: '/api/v1/links/{linkID}', optionalBody: true)
  Future<chopper.Response<ShareLink>> _updateShareLink({
    @Path('linkID') required int? linkID,
    @Body() required LinkChanges? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change a share link\'s access, password or expiry',
      operationId: 'updateShareLink',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["links"],
      deprecated: false,
    ),
  });

  ///List the folders and notes in a folder
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  Future<chopper.Response<NotesListing>> listNotes({String? path}) {
    generatedMapping.putIfAbsent(NotesListing, () => NotesListing.fromJsonFactory);

    return _listNotes(path: path);
  }

  ///List the folders and notes in a folder
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  @GET(path: '/api/v1/notes/list')
  Future<chopper.Response<NotesListing>> _listNotes({
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List the folders and notes in a folder',
      operationId: 'listNotes',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["notes"],
      deprecated: false,
    ),
  });

  ///Which folder holds the user's notes
  Future<chopper.Response<NotesSettings>> getNotesSettings() {
    generatedMapping.putIfAbsent(NotesSettings, () => NotesSettings.fromJsonFactory);

    return _getNotesSettings();
  }

  ///Which folder holds the user's notes
  @GET(path: '/api/v1/notes/settings')
  Future<chopper.Response<NotesSettings>> _getNotesSettings({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Which folder holds the user\'s notes',
      operationId: 'getNotesSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["notes"],
      deprecated: false,
    ),
  });

  ///Choose the folder that holds the user's notes; it must already exist
  Future<chopper.Response<NotesSettings>> setNotesSettings({required NotesSettings? body}) {
    generatedMapping.putIfAbsent(NotesSettings, () => NotesSettings.fromJsonFactory);

    return _setNotesSettings(body: body);
  }

  ///Choose the folder that holds the user's notes; it must already exist
  @PUT(path: '/api/v1/notes/settings', optionalBody: true)
  Future<chopper.Response<NotesSettings>> _setNotesSettings({
    @Body() required NotesSettings? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose the folder that holds the user\'s notes; it must already exist',
      operationId: 'setNotesSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["notes"],
      deprecated: false,
    ),
  });

  ///The logged-in user's notifications after a cursor, oldest first
  ///@param after Cursor from the previous page; 0 starts from the oldest kept, -1 returns nothing and only the latest cursor
  ///@param limit Maximum number of notifications to return; the server caps it
  Future<chopper.Response<NotificationPage>> listNotifications({int? after, int? limit}) {
    generatedMapping.putIfAbsent(NotificationPage, () => NotificationPage.fromJsonFactory);

    return _listNotifications(after: after, limit: limit);
  }

  ///The logged-in user's notifications after a cursor, oldest first
  ///@param after Cursor from the previous page; 0 starts from the oldest kept, -1 returns nothing and only the latest cursor
  ///@param limit Maximum number of notifications to return; the server caps it
  @GET(path: '/api/v1/notifications')
  Future<chopper.Response<NotificationPage>> _listNotifications({
    @Query('after') int? after,
    @Query('limit') int? limit,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user\'s notifications after a cursor, oldest first',
      operationId: 'listNotifications',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["notifications"],
      deprecated: false,
    ),
  });

  ///Mark the logged-in user's notifications as read up to one
  Future<chopper.Response> markNotificationsRead({required MarkNotificationsReadInputBody? body}) {
    return _markNotificationsRead(body: body);
  }

  ///Mark the logged-in user's notifications as read up to one
  @POST(path: '/api/v1/notifications/read', optionalBody: true)
  Future<chopper.Response> _markNotificationsRead({
    @Body() required MarkNotificationsReadInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Mark the logged-in user\'s notifications as read up to one',
      operationId: 'markNotificationsRead',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["notifications"],
      deprecated: false,
    ),
  });

  ///Which files the document editor can open
  Future<chopper.Response<EditorCapabilities>> getOfficeCapabilities() {
    generatedMapping.putIfAbsent(EditorCapabilities, () => EditorCapabilities.fromJsonFactory);

    return _getOfficeCapabilities();
  }

  ///Which files the document editor can open
  @GET(path: '/api/v1/office/capabilities')
  Future<chopper.Response<EditorCapabilities>> _getOfficeCapabilities({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Which files the document editor can open',
      operationId: 'getOfficeCapabilities',
      consumes: [],
      produces: [],
      security: [],
      tags: ["office"],
      deprecated: false,
    ),
  });

  ///Let the document editor open a file
  Future<chopper.Response<EditorSession>> startOfficeSession({required OfficeSessionRequest? body}) {
    generatedMapping.putIfAbsent(EditorSession, () => EditorSession.fromJsonFactory);

    return _startOfficeSession(body: body);
  }

  ///Let the document editor open a file
  @POST(path: '/api/v1/office/sessions', optionalBody: true)
  Future<chopper.Response<EditorSession>> _startOfficeSession({
    @Body() required OfficeSessionRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Let the document editor open a file',
      operationId: 'startOfficeSession',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["office"],
      deprecated: false,
    ),
  });

  ///The address nearest to a point, such as where a photo was taken
  ///@param latitude
  ///@param longitude
  Future<chopper.Response<Place>> getPlaceAt({required num? latitude, required num? longitude}) {
    generatedMapping.putIfAbsent(Place, () => Place.fromJsonFactory);

    return _getPlaceAt(latitude: latitude, longitude: longitude);
  }

  ///The address nearest to a point, such as where a photo was taken
  ///@param latitude
  ///@param longitude
  @GET(path: '/api/v1/places/at')
  Future<chopper.Response<Place>> _getPlaceAt({
    @Query('latitude') required num? latitude,
    @Query('longitude') required num? longitude,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The address nearest to a point, such as where a photo was taken',
      operationId: 'getPlaceAt',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["places"],
      deprecated: false,
    ),
  });

  ///A map centred on an address or place, drawn by the server
  ///@param location An address or place, looked up to centre the map on; without one the map centres on latitude and longitude
  ///@param latitude
  ///@param longitude
  ///@param width Width in logical pixels
  ///@param height Height in logical pixels
  ///@param scale Pixel density; 2 and up get a map twice the size showing the same area
  Future<chopper.Response<String>> getPlaceMap({
    String? location,
    num? latitude,
    num? longitude,
    int? width,
    int? height,
    int? scale,
  }) {
    return _getPlaceMap(
      location: location,
      latitude: latitude,
      longitude: longitude,
      width: width,
      height: height,
      scale: scale,
    );
  }

  ///A map centred on an address or place, drawn by the server
  ///@param location An address or place, looked up to centre the map on; without one the map centres on latitude and longitude
  ///@param latitude
  ///@param longitude
  ///@param width Width in logical pixels
  ///@param height Height in logical pixels
  ///@param scale Pixel density; 2 and up get a map twice the size showing the same area
  @GET(path: '/api/v1/places/map')
  Future<chopper.Response<String>> _getPlaceMap({
    @Query('location') String? location,
    @Query('latitude') num? latitude,
    @Query('longitude') num? longitude,
    @Query('width') int? width,
    @Query('height') int? height,
    @Query('scale') int? scale,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'A map centred on an address or place, drawn by the server',
      operationId: 'getPlaceMap',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["places"],
      deprecated: false,
    ),
  });

  ///Addresses and places matching what has been typed, for autocomplete
  ///@param q What has been typed of an address or place so far
  Future<chopper.Response<PlaceSuggestions>> suggestPlaces({required String? q}) {
    generatedMapping.putIfAbsent(PlaceSuggestions, () => PlaceSuggestions.fromJsonFactory);

    return _suggestPlaces(q: q);
  }

  ///Addresses and places matching what has been typed, for autocomplete
  ///@param q What has been typed of an address or place so far
  @GET(path: '/api/v1/places/suggestions')
  Future<chopper.Response<PlaceSuggestions>> _suggestPlaces({
    @Query('q') required String? q,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Addresses and places matching what has been typed, for autocomplete',
      operationId: 'suggestPlaces',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["places"],
      deprecated: false,
    ),
  });

  ///What a share link points to; hidden while it needs a password
  ///@param code
  Future<chopper.Response<LinkInfo>> getPublicLink({required String? code}) {
    generatedMapping.putIfAbsent(LinkInfo, () => LinkInfo.fromJsonFactory);

    return _getPublicLink(code: code);
  }

  ///What a share link points to; hidden while it needs a password
  ///@param code
  @GET(path: '/api/v1/public/links/{code}')
  Future<chopper.Response<LinkInfo>> _getPublicLink({
    @Path('code') required String? code,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What a share link points to; hidden while it needs a password',
      operationId: 'getPublicLink',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Download a folder inside a share link as a zip
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  Future<chopper.Response<Stream<List<int>>>> downloadPublicLinkArchive({
    required String? code,
    String? path,
    String? token,
    String? xPolderShareToken,
  }) {
    return _downloadPublicLinkArchive(
      code: code,
      path: path,
      token: token,
      xPolderShareToken: xPolderShareToken?.toString(),
    );
  }

  ///Download a folder inside a share link as a zip
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  @GET(path: '/api/v1/public/links/{code}/archive')
  Future<chopper.Response<Stream<List<int>>>> _downloadPublicLinkArchive({
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('token') String? token,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a folder inside a share link as a zip',
      operationId: 'downloadPublicLinkArchive',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Download a file inside a share link; supports Range
  ///@param code
  ///@param path
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param download Ask the browser to save the file instead of showing it
  Future<chopper.Response<Stream<List<int>>>> downloadPublicLinkFile({
    required String? code,
    String? path,
    String? token,
    String? xPolderShareToken,
    String? range,
    bool? download,
  }) {
    return _downloadPublicLinkFile(
      code: code,
      path: path,
      token: token,
      xPolderShareToken: xPolderShareToken?.toString(),
      range: range?.toString(),
      download: download,
    );
  }

  ///Download a file inside a share link; supports Range
  ///@param code
  ///@param path
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param download Ask the browser to save the file instead of showing it
  @GET(path: '/api/v1/public/links/{code}/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadPublicLinkFile({
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('token') String? token,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @Header('Range') String? range,
    @Query('download') bool? download,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a file inside a share link; supports Range',
      operationId: 'downloadPublicLinkFile',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Upload a file into a share link that accepts uploads; it never replaces an existing file
  ///@param code
  ///@param path Where to put the file inside the linked folder; a number is added to the name when it is taken
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param X-Polder-Transfer-Id
  Future<chopper.Response<Entry>> uploadPublicLinkFile({
    required String? code,
    String? path,
    DateTime? mtime,
    String? xPolderShareToken,
    String? xPolderTransferId,
    required Object? body,
  }) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _uploadPublicLinkFile(
      code: code,
      path: path,
      mtime: mtime,
      xPolderShareToken: xPolderShareToken?.toString(),
      xPolderTransferId: xPolderTransferId?.toString(),
      body: body,
    );
  }

  ///Upload a file into a share link that accepts uploads; it never replaces an existing file
  ///@param code
  ///@param path Where to put the file inside the linked folder; a number is added to the name when it is taken
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param X-Polder-Transfer-Id
  @PUT(path: '/api/v1/public/links/{code}/content', optionalBody: true)
  Future<chopper.Response<Entry>> _uploadPublicLinkFile({
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('mtime') DateTime? mtime,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @Header('X-Polder-Transfer-Id') String? xPolderTransferId,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Upload a file into a share link that accepts uploads; it never replaces an existing file',
      operationId: 'uploadPublicLinkFile',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///List a folder inside a share link
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  Future<chopper.Response<ListResponse>> listPublicLinkFiles({
    required String? code,
    String? path,
    String? token,
    String? xPolderShareToken,
  }) {
    generatedMapping.putIfAbsent(ListResponse, () => ListResponse.fromJsonFactory);

    return _listPublicLinkFiles(code: code, path: path, token: token, xPolderShareToken: xPolderShareToken?.toString());
  }

  ///List a folder inside a share link
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  @GET(path: '/api/v1/public/links/{code}/list')
  Future<chopper.Response<ListResponse>> _listPublicLinkFiles({
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('token') String? token,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List a folder inside a share link',
      operationId: 'listPublicLinkFiles',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Let the document editor show a file inside a share link, read-only
  ///@param code
  ///@param X-Polder-Share-Token The token from unlocking
  Future<chopper.Response<EditorSession>> startPublicLinkOfficeSession({
    required String? code,
    String? xPolderShareToken,
    required LinkOfficeSessionInputBody? body,
  }) {
    generatedMapping.putIfAbsent(EditorSession, () => EditorSession.fromJsonFactory);

    return _startPublicLinkOfficeSession(code: code, xPolderShareToken: xPolderShareToken?.toString(), body: body);
  }

  ///Let the document editor show a file inside a share link, read-only
  ///@param code
  ///@param X-Polder-Share-Token The token from unlocking
  @POST(path: '/api/v1/public/links/{code}/office-sessions', optionalBody: true)
  Future<chopper.Response<EditorSession>> _startPublicLinkOfficeSession({
    @Path('code') required String? code,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @Body() required LinkOfficeSessionInputBody? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Let the document editor show a file inside a share link, read-only',
      operationId: 'startPublicLinkOfficeSession',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share link
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param code
  ///@param path
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param size Thumbnail width and height in pixels
  Future<chopper.Response<Stream<List<int>>>> previewPublicLinkFile({
    String? v,
    required String? code,
    String? path,
    String? token,
    String? xPolderShareToken,
    enums.ApiV1PublicLinksCodePreviewGetSize? size,
  }) {
    return _previewPublicLinkFile(
      v: v,
      code: code,
      path: path,
      token: token,
      xPolderShareToken: xPolderShareToken?.toString(),
      size: size?.value?.toString(),
    );
  }

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share link
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param code
  ///@param path
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  ///@param size Thumbnail width and height in pixels
  @GET(path: '/api/v1/public/links/{code}/preview')
  Future<chopper.Response<Stream<List<int>>>> _previewPublicLinkFile({
    @Query('v') String? v,
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('token') String? token,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @Query('size') String? size,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share link',
      operationId: 'previewPublicLinkFile',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Get one file or folder inside a share link, or an image a note in it shows
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  Future<chopper.Response<Entry>> statPublicLinkFile({
    required String? code,
    String? path,
    String? token,
    String? xPolderShareToken,
  }) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _statPublicLinkFile(code: code, path: path, token: token, xPolderShareToken: xPolderShareToken?.toString());
  }

  ///Get one file or folder inside a share link, or an image a note in it shows
  ///@param code
  ///@param path Path inside the link; / or empty is the linked item itself
  ///@param token The token from unlocking, for requests that cannot send headers
  ///@param X-Polder-Share-Token The token from unlocking
  @GET(path: '/api/v1/public/links/{code}/stat')
  Future<chopper.Response<Entry>> _statPublicLinkFile({
    @Path('code') required String? code,
    @Query('path') String? path,
    @Query('token') String? token,
    @Header('X-Polder-Share-Token') String? xPolderShareToken,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get one file or folder inside a share link, or an image a note in it shows',
      operationId: 'statPublicLinkFile',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Enter a share link's password, or open a link without one, to get a token for its contents
  ///@param code
  Future<chopper.Response<LinkUnlock>> unlockPublicLink({required String? code, required UnlockRequest? body}) {
    generatedMapping.putIfAbsent(LinkUnlock, () => LinkUnlock.fromJsonFactory);

    return _unlockPublicLink(code: code, body: body);
  }

  ///Enter a share link's password, or open a link without one, to get a token for its contents
  ///@param code
  @POST(path: '/api/v1/public/links/{code}/unlock', optionalBody: true)
  Future<chopper.Response<LinkUnlock>> _unlockPublicLink({
    @Path('code') required String? code,
    @Body() required UnlockRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Enter a share link\'s password, or open a link without one, to get a token for its contents',
      operationId: 'unlockPublicLink',
      consumes: [],
      produces: [],
      security: [],
      tags: ["public"],
      deprecated: false,
    ),
  });

  ///Create a recipe note from a web page, with its ingredients, steps and images
  Future<chopper.Response<Entry>> importRecipe({required RecipeImportRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _importRecipe(body: body);
  }

  ///Create a recipe note from a web page, with its ingredients, steps and images
  @POST(path: '/api/v1/recipes/import', optionalBody: true)
  Future<chopper.Response<Entry>> _importRecipe({
    @Body() required RecipeImportRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a recipe note from a web page, with its ingredients, steps and images',
      operationId: 'importRecipe',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["recipes"],
      deprecated: false,
    ),
  });

  ///Find files and folders by name, text inside them, type, date and size
  ///@param q What to look for; see the operation description for filters
  ///@param limit
  ///@param offset
  Future<chopper.Response<Results>> searchFiles({String? q, int? limit, int? offset}) {
    generatedMapping.putIfAbsent(Results, () => Results.fromJsonFactory);

    return _searchFiles(q: q, limit: limit, offset: offset);
  }

  ///Find files and folders by name, text inside them, type, date and size
  ///@param q What to look for; see the operation description for filters
  ///@param limit
  ///@param offset
  @GET(path: '/api/v1/search')
  Future<chopper.Response<Results>> _searchFiles({
    @Query('q') String? q,
    @Query('limit') int? limit,
    @Query('offset') int? offset,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '''Free text matches names fuzzily: substrings, abbreviations such as `invq3` for invoice_q3.pdf, and small typos. It also matches the text inside files when the server reads it, including text recognised in images and scans; every word must appear, and quotes match a phrase. Name matches come first. Filters narrow the results; they have the form `key<op>values`:

- `type` (also `kind`, `is`): `folder`, `file`, a top-level MIME type (`image`, `video`, `text`…), an extension, a MIME subtype or a whole MIME type, such as `type=image,pdf,md` or `type=application/zip`
- `ext`: extensions only
- `in`: a folder and everything below it, such as `in="/My Docs"`
- `modified` (also `date`): `2024`, `2024-06`, `2024-06-15`, `today`, `yesterday`, or a relative `7d`, `2w`, `3m`, `1y`
- `size`: such as `10mb`, `500kb`, `1.5gb`
- `tag` (also `tags`): the user\'s tags, such as `tag=work`; `#work` is short for `tag=work` and `-#work` excludes it

Operators are `=` or `:` (is), `!=` or a leading `-` (is not), and `>`, `>=`, `<`, `<=` for modified and size. Commas separate alternatives, separate filters must all hold, and `modified=a..b` or `size=a..b` is a range. A relative date is a moment: `modified>7d` is newer than a week ago.

`type=event` leaves files out and searches only calendar events, which `/search/events` returns.''',
      summary: 'Find files and folders by name, text inside them, type, date and size',
      operationId: 'searchFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["search"],
      deprecated: false,
    ),
  });

  ///Find calendar events by text, calendar, repetition and date
  ///@param q What to look for; see the operation description for filters
  ///@param limit
  ///@param offset
  Future<chopper.Response<EventResults>> searchEvents({String? q, int? limit, int? offset}) {
    generatedMapping.putIfAbsent(EventResults, () => EventResults.fromJsonFactory);

    return _searchEvents(q: q, limit: limit, offset: offset);
  }

  ///Find calendar events by text, calendar, repetition and date
  ///@param q What to look for; see the operation description for filters
  ///@param limit
  ///@param offset
  @GET(path: '/api/v1/search/events')
  Future<chopper.Response<EventResults>> _searchEvents({
    @Query('q') String? q,
    @Query('limit') int? limit,
    @Query('offset') int? offset,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '''Finds calendar events by their summary, location, categories and description, with the same query syntax as `/search`. A repeating event is listed once, at its next occurrence, or at its last one when the series is over. Upcoming events come first, soonest first, then past events, most recent first. Event filters:

- `type=event` (also `is:event`): only events; any file-only filter (`ext`, `in`, `modified`, `size`, `tag`) leaves events out
- `calendar` (also `cal`): a calendar name or ID, such as `calendar=Work`; hidden calendars are searched only when named
- `repeats` (also `repeat`, `recurring`): `yes`, `no`, `daily`, `weekly`, `monthly` or `yearly`
- `when`: `upcoming`, `past`, `today`, or a date such as `2024-06` to pick the occurrence in that period''',
      summary: 'Find calendar events by text, calendar, repetition and date',
      operationId: 'searchEvents',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["search"],
      deprecated: false,
    ),
  });

  ///Complete the search filter under the cursor
  ///@param q
  ///@param cursor Caret position in the query, in UTF-16 code units
  Future<chopper.Response<Suggestions>> suggestSearch({String? q, int? cursor}) {
    generatedMapping.putIfAbsent(Suggestions, () => Suggestions.fromJsonFactory);

    return _suggestSearch(q: q, cursor: cursor);
  }

  ///Complete the search filter under the cursor
  ///@param q
  ///@param cursor Caret position in the query, in UTF-16 code units
  @GET(path: '/api/v1/search/suggest')
  Future<chopper.Response<Suggestions>> _suggestSearch({
    @Query('q') String? q,
    @Query('cursor') int? cursor,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Complete the search filter under the cursor',
      operationId: 'suggestSearch',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["search"],
      deprecated: false,
    ),
  });

  ///Version, commit and build of the server binary
  ///@param challenge Random text from an app checking whether its server answers at a local address
  Future<chopper.Response<ServerInfo>> getServerInfo({String? challenge}) {
    generatedMapping.putIfAbsent(ServerInfo, () => ServerInfo.fromJsonFactory);

    return _getServerInfo(challenge: challenge);
  }

  ///Version, commit and build of the server binary
  ///@param challenge Random text from an app checking whether its server answers at a local address
  @GET(path: '/api/v1/server/info')
  Future<chopper.Response<ServerInfo>> _getServerInfo({
    @Query('challenge') String? challenge,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Version, commit and build of the server binary',
      operationId: 'getServerInfo',
      consumes: [],
      produces: [],
      security: [],
      tags: ["server"],
      deprecated: false,
    ),
  });

  ///Which server this is, so an app can check it at a local address
  Future<chopper.Response<ServerInstance>> getServerInstance() {
    generatedMapping.putIfAbsent(ServerInstance, () => ServerInstance.fromJsonFactory);

    return _getServerInstance();
  }

  ///Which server this is, so an app can check it at a local address
  @GET(path: '/api/v1/server/instance')
  Future<chopper.Response<ServerInstance>> _getServerInstance({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Which server this is, so an app can check it at a local address',
      operationId: 'getServerInstance',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["server"],
      deprecated: false,
    ),
  });

  ///Whether the server still needs its first account
  Future<chopper.Response<SetupStatus>> getSetupStatus() {
    generatedMapping.putIfAbsent(SetupStatus, () => SetupStatus.fromJsonFactory);

    return _getSetupStatus();
  }

  ///Whether the server still needs its first account
  @GET(path: '/api/v1/setup')
  Future<chopper.Response<SetupStatus>> _getSetupStatus({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Whether the server still needs its first account',
      operationId: 'getSetupStatus',
      consumes: [],
      produces: [],
      security: [],
      tags: ["setup"],
      deprecated: false,
    ),
  });

  ///Create the first administrator account
  Future<chopper.Response<TokenPair>> setup({required CredentialsRequest? body}) {
    generatedMapping.putIfAbsent(TokenPair, () => TokenPair.fromJsonFactory);

    return _setup(body: body);
  }

  ///Create the first administrator account
  @POST(path: '/api/v1/setup', optionalBody: true)
  Future<chopper.Response<TokenPair>> _setup({
    @Body() required CredentialsRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create the first administrator account',
      operationId: 'setup',
      consumes: [],
      produces: [],
      security: [],
      tags: ["setup"],
      deprecated: false,
    ),
  });

  ///Share a file or folder with a user or group
  Future<chopper.Response<Share>> createShare({required NewShare? body}) {
    generatedMapping.putIfAbsent(Share, () => Share.fromJsonFactory);

    return _createShare(body: body);
  }

  ///Share a file or folder with a user or group
  @POST(path: '/api/v1/shares', optionalBody: true)
  Future<chopper.Response<Share>> _createShare({
    @Body() required NewShare? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Share a file or folder with a user or group',
      operationId: 'createShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///What others share with the logged-in user, directly or through a group
  Future<chopper.Response<List<IncomingShare>>> listIncomingShares() {
    generatedMapping.putIfAbsent(IncomingShare, () => IncomingShare.fromJsonFactory);

    return _listIncomingShares();
  }

  ///What others share with the logged-in user, directly or through a group
  @GET(path: '/api/v1/shares/incoming')
  Future<chopper.Response<List<IncomingShare>>> _listIncomingShares({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What others share with the logged-in user, directly or through a group',
      operationId: 'listIncomingShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Accept a share so it appears in the logged-in user's files
  ///@param shareID
  Future<chopper.Response> acceptShare({required int? shareID}) {
    return _acceptShare(shareID: shareID);
  }

  ///Accept a share so it appears in the logged-in user's files
  ///@param shareID
  @POST(path: '/api/v1/shares/incoming/{shareID}/accept', optionalBody: true)
  Future<chopper.Response> _acceptShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Accept a share so it appears in the logged-in user\'s files',
      operationId: 'acceptShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Decline a share; it no longer appears for the logged-in user
  ///@param shareID
  Future<chopper.Response> declineShare({required int? shareID}) {
    return _declineShare(shareID: shareID);
  }

  ///Decline a share; it no longer appears for the logged-in user
  ///@param shareID
  @POST(path: '/api/v1/shares/incoming/{shareID}/decline', optionalBody: true)
  Future<chopper.Response> _declineShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Decline a share; it no longer appears for the logged-in user',
      operationId: 'declineShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///What the logged-in user shares with others
  ///@param fileId Only shares of this file; 0 or absent for all
  Future<chopper.Response<List<Share>>> listOutgoingShares({int? fileId}) {
    generatedMapping.putIfAbsent(Share, () => Share.fromJsonFactory);

    return _listOutgoingShares(fileId: fileId);
  }

  ///What the logged-in user shares with others
  ///@param fileId Only shares of this file; 0 or absent for all
  @GET(path: '/api/v1/shares/outgoing')
  Future<chopper.Response<List<Share>>> _listOutgoingShares({
    @Query('fileId') int? fileId,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'What the logged-in user shares with others',
      operationId: 'listOutgoingShares',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Whether shares appear in the logged-in user's files
  Future<chopper.Response<ShareDisplaySettings>> getShareDisplaySettings() {
    generatedMapping.putIfAbsent(ShareDisplaySettings, () => ShareDisplaySettings.fromJsonFactory);

    return _getShareDisplaySettings();
  }

  ///Whether shares appear in the logged-in user's files
  @GET(path: '/api/v1/shares/settings')
  Future<chopper.Response<ShareDisplaySettings>> _getShareDisplaySettings({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Whether shares appear in the logged-in user\'s files',
      operationId: 'getShareDisplaySettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Show or hide shares at the root of the logged-in user's files
  Future<chopper.Response<ShareDisplaySettings>> setShareDisplaySettings({required ShareDisplaySettings? body}) {
    generatedMapping.putIfAbsent(ShareDisplaySettings, () => ShareDisplaySettings.fromJsonFactory);

    return _setShareDisplaySettings(body: body);
  }

  ///Show or hide shares at the root of the logged-in user's files
  @PUT(path: '/api/v1/shares/settings', optionalBody: true)
  Future<chopper.Response<ShareDisplaySettings>> _setShareDisplaySettings({
    @Body() required ShareDisplaySettings? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Show or hide shares at the root of the logged-in user\'s files',
      operationId: 'setShareDisplaySettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Stop sharing; recipients of a direct share may also remove it
  ///@param shareID
  Future<chopper.Response> deleteShare({required int? shareID}) {
    return _deleteShare(shareID: shareID);
  }

  ///Stop sharing; recipients of a direct share may also remove it
  ///@param shareID
  @DELETE(path: '/api/v1/shares/{shareID}')
  Future<chopper.Response> _deleteShare({
    @Path('shareID') required int? shareID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Stop sharing; recipients of a direct share may also remove it',
      operationId: 'deleteShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Change what a share's recipients may do
  ///@param shareID
  Future<chopper.Response<Share>> updateShare({required int? shareID, required ShareChanges? body}) {
    generatedMapping.putIfAbsent(Share, () => Share.fromJsonFactory);

    return _updateShare(shareID: shareID, body: body);
  }

  ///Change what a share's recipients may do
  ///@param shareID
  @PATCH(path: '/api/v1/shares/{shareID}', optionalBody: true)
  Future<chopper.Response<Share>> _updateShare({
    @Path('shareID') required int? shareID,
    @Body() required ShareChanges? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Change what a share\'s recipients may do',
      operationId: 'updateShare',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Download a folder inside a share as a zip
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  Future<chopper.Response<Stream<List<int>>>> downloadShareArchive({required int? shareID, String? path}) {
    return _downloadShareArchive(shareID: shareID, path: path);
  }

  ///Download a folder inside a share as a zip
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  @GET(path: '/api/v1/shares/{shareID}/archive')
  Future<chopper.Response<Stream<List<int>>>> _downloadShareArchive({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a folder inside a share as a zip',
      operationId: 'downloadShareArchive',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Download a file inside a share; supports Range
  ///@param shareID
  ///@param path Path inside the share
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param download Ask the browser to save the file instead of showing it
  Future<chopper.Response<Stream<List<int>>>> downloadShareFile({
    required int? shareID,
    String? path,
    String? range,
    bool? download,
  }) {
    return _downloadShareFile(shareID: shareID, path: path, range: range?.toString(), download: download);
  }

  ///Download a file inside a share; supports Range
  ///@param shareID
  ///@param path Path inside the share
  ///@param Range Byte range to send, such as bytes=0-1023
  ///@param download Ask the browser to save the file instead of showing it
  @GET(path: '/api/v1/shares/{shareID}/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @Header('Range') String? range,
    @Query('download') bool? download,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a file inside a share; supports Range',
      operationId: 'downloadShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Upload a file into a share that allows changes
  ///@param shareID
  ///@param path Where to store the file inside the share
  ///@param baseRev Revision this content replaces: 0 when the file must not exist yet, -1 to overwrite whatever is there
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Transfer-Id Any ID the client picks; live transfer events echo it back as clientId
  Future<chopper.Response<Entry>> uploadShareFile({
    required int? shareID,
    String? path,
    int? baseRev,
    DateTime? mtime,
    String? xPolderTransferId,
    required Object? body,
  }) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _uploadShareFile(
      shareID: shareID,
      path: path,
      baseRev: baseRev,
      mtime: mtime,
      xPolderTransferId: xPolderTransferId?.toString(),
      body: body,
    );
  }

  ///Upload a file into a share that allows changes
  ///@param shareID
  ///@param path Where to store the file inside the share
  ///@param baseRev Revision this content replaces: 0 when the file must not exist yet, -1 to overwrite whatever is there
  ///@param mtime Modification time to record, as RFC 3339; defaults to now
  ///@param X-Polder-Transfer-Id Any ID the client picks; live transfer events echo it back as clientId
  @PUT(path: '/api/v1/shares/{shareID}/content', optionalBody: true)
  Future<chopper.Response<Entry>> _uploadShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @Query('baseRev') int? baseRev,
    @Query('mtime') DateTime? mtime,
    @Header('X-Polder-Transfer-Id') String? xPolderTransferId,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Upload a file into a share that allows changes',
      operationId: 'uploadShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Copy inside a share that allows changes
  ///@param shareID
  Future<chopper.Response<Entry>> copyShareFile({required int? shareID, required CopyRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _copyShareFile(shareID: shareID, body: body);
  }

  ///Copy inside a share that allows changes
  ///@param shareID
  @POST(path: '/api/v1/shares/{shareID}/copy', optionalBody: true)
  Future<chopper.Response<Entry>> _copyShareFile({
    @Path('shareID') required int? shareID,
    @Body() required CopyRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Copy inside a share that allows changes',
      operationId: 'copyShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Delete inside a share that allows changes; it goes to the owner's trash
  ///@param shareID
  ///@param path
  ///@param baseRev Revision the client last saw; -1 deletes whatever is there
  Future<chopper.Response> deleteShareFile({required int? shareID, String? path, int? baseRev}) {
    return _deleteShareFile(shareID: shareID, path: path, baseRev: baseRev);
  }

  ///Delete inside a share that allows changes; it goes to the owner's trash
  ///@param shareID
  ///@param path
  ///@param baseRev Revision the client last saw; -1 deletes whatever is there
  @DELETE(path: '/api/v1/shares/{shareID}/files')
  Future<chopper.Response> _deleteShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @Query('baseRev') int? baseRev,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete inside a share that allows changes; it goes to the owner\'s trash',
      operationId: 'deleteShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///List a folder inside a share
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  Future<chopper.Response<ListResponse>> listShareFiles({required int? shareID, String? path}) {
    generatedMapping.putIfAbsent(ListResponse, () => ListResponse.fromJsonFactory);

    return _listShareFiles(shareID: shareID, path: path);
  }

  ///List a folder inside a share
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  @GET(path: '/api/v1/shares/{shareID}/list')
  Future<chopper.Response<ListResponse>> _listShareFiles({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List a folder inside a share',
      operationId: 'listShareFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Create a folder inside a share that allows changes
  ///@param shareID
  Future<chopper.Response<Entry>> makeShareDirectory({required int? shareID, required PathRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _makeShareDirectory(shareID: shareID, body: body);
  }

  ///Create a folder inside a share that allows changes
  ///@param shareID
  @POST(path: '/api/v1/shares/{shareID}/mkdir', optionalBody: true)
  Future<chopper.Response<Entry>> _makeShareDirectory({
    @Path('shareID') required int? shareID,
    @Body() required PathRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a folder inside a share that allows changes',
      operationId: 'makeShareDirectory',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Move or rename inside a share that allows changes
  ///@param shareID
  Future<chopper.Response<Entry>> moveShareFile({required int? shareID, required MoveRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _moveShareFile(shareID: shareID, body: body);
  }

  ///Move or rename inside a share that allows changes
  ///@param shareID
  @POST(path: '/api/v1/shares/{shareID}/move', optionalBody: true)
  Future<chopper.Response<Entry>> _moveShareFile({
    @Path('shareID') required int? shareID,
    @Body() required MoveRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Move or rename inside a share that allows changes',
      operationId: 'moveShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share
  ///@param shareID
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path
  ///@param size Thumbnail width and height in pixels
  Future<chopper.Response<Stream<List<int>>>> previewShareFile({
    required int? shareID,
    String? v,
    String? path,
    enums.ApiV1SharesShareIDPreviewGetSize? size,
  }) {
    return _previewShareFile(shareID: shareID, v: v, path: path, size: size?.value?.toString());
  }

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share
  ///@param shareID
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param path
  ///@param size Thumbnail width and height in pixels
  @GET(path: '/api/v1/shares/{shareID}/preview')
  Future<chopper.Response<Stream<List<int>>>> _previewShareFile({
    @Path('shareID') required int? shareID,
    @Query('v') String? v,
    @Query('path') String? path,
    @Query('size') String? size,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a thumbnail (JPEG, or PNG when it has transparency) of a file inside a share',
      operationId: 'previewShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Get one file or folder inside a share
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  Future<chopper.Response<Entry>> statShareFile({required int? shareID, String? path}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _statShareFile(shareID: shareID, path: path);
  }

  ///Get one file or folder inside a share
  ///@param shareID
  ///@param path Path inside the share; / or empty is the shared item itself
  @GET(path: '/api/v1/shares/{shareID}/stat')
  Future<chopper.Response<Entry>> _statShareFile({
    @Path('shareID') required int? shareID,
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get one file or folder inside a share',
      operationId: 'statShareFile',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["shares"],
      deprecated: false,
    ),
  });

  ///Start uploading a batch of files; returns the chunks the server is missing
  Future<chopper.Response<BatchStatus>> createUploadBatch({required BatchRequest? body}) {
    generatedMapping.putIfAbsent(BatchStatus, () => BatchStatus.fromJsonFactory);

    return _createUploadBatch(body: body);
  }

  ///Start uploading a batch of files; returns the chunks the server is missing
  @POST(path: '/api/v1/sync/batches', optionalBody: true)
  Future<chopper.Response<BatchStatus>> _createUploadBatch({
    @Body() required BatchRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Start uploading a batch of files; returns the chunks the server is missing',
      operationId: 'createUploadBatch',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Cancel a batch; files already stored stay
  ///@param batchID
  Future<chopper.Response> abortUploadBatch({required String? batchID}) {
    return _abortUploadBatch(batchID: batchID);
  }

  ///Cancel a batch; files already stored stay
  ///@param batchID
  @DELETE(path: '/api/v1/sync/batches/{batchID}')
  Future<chopper.Response> _abortUploadBatch({
    @Path('batchID') required String? batchID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Cancel a batch; files already stored stay',
      operationId: 'abortUploadBatch',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Get the chunks a batch is still missing and the files that are done
  ///@param batchID
  Future<chopper.Response<BatchStatus>> getUploadBatch({required String? batchID}) {
    generatedMapping.putIfAbsent(BatchStatus, () => BatchStatus.fromJsonFactory);

    return _getUploadBatch(batchID: batchID);
  }

  ///Get the chunks a batch is still missing and the files that are done
  ///@param batchID
  @GET(path: '/api/v1/sync/batches/{batchID}')
  Future<chopper.Response<BatchStatus>> _getUploadBatch({
    @Path('batchID') required String? batchID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get the chunks a batch is still missing and the files that are done',
      operationId: 'getUploadBatch',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Send the missing chunks back to back as one body; each file is stored once it is complete
  ///@param batchID
  Future<chopper.Response<BatchStatus>> streamUploadBatch({required String? batchID, required Object? body}) {
    generatedMapping.putIfAbsent(BatchStatus, () => BatchStatus.fromJsonFactory);

    return _streamUploadBatch(batchID: batchID, body: body);
  }

  ///Send the missing chunks back to back as one body; each file is stored once it is complete
  ///@param batchID
  @PUT(path: '/api/v1/sync/batches/{batchID}/stream', optionalBody: true)
  Future<chopper.Response<BatchStatus>> _streamUploadBatch({
    @Path('batchID') required String? batchID,
    @Body() required Object? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Send the missing chunks back to back as one body; each file is stored once it is complete',
      operationId: 'streamUploadBatch',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Page through changes since a cursor
  ///@param cursor Cursor from the previous page; 0 starts from the beginning, -1 returns no changes and only the latest cursor
  ///@param limit Maximum number of changes to return; the server caps it
  Future<chopper.Response<ChangePage>> listChanges({int? cursor, int? limit}) {
    generatedMapping.putIfAbsent(ChangePage, () => ChangePage.fromJsonFactory);

    return _listChanges(cursor: cursor, limit: limit);
  }

  ///Page through changes since a cursor
  ///@param cursor Cursor from the previous page; 0 starts from the beginning, -1 returns no changes and only the latest cursor
  ///@param limit Maximum number of changes to return; the server caps it
  @GET(path: '/api/v1/sync/changes')
  Future<chopper.Response<ChangePage>> _listChanges({
    @Query('cursor') int? cursor,
    @Query('limit') int? limit,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Page through changes since a cursor',
      operationId: 'listChanges',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Send several files in one response: per file a JSON header line, then exactly size bytes of content
  Future<chopper.Response<Stream<List<int>>>> downloadSyncFiles({required DownloadRequest? body}) {
    return _downloadSyncFiles(body: body);
  }

  ///Send several files in one response: per file a JSON header line, then exactly size bytes of content
  @POST(path: '/api/v1/sync/downloads', optionalBody: true)
  Future<chopper.Response<Stream<List<int>>>> _downloadSyncFiles({
    @Body() required DownloadRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Send several files in one response: per file a JSON header line, then exactly size bytes of content',
      operationId: 'downloadSyncFiles',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///Get a file's chunk manifest for delta sync
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  Future<chopper.Response<Manifest>> getManifest({String? path}) {
    generatedMapping.putIfAbsent(Manifest, () => Manifest.fromJsonFactory);

    return _getManifest(path: path);
  }

  ///Get a file's chunk manifest for delta sync
  ///@param path Path inside the user's storage, such as /Photos/cat.jpg; empty means the root
  @GET(path: '/api/v1/sync/manifest')
  Future<chopper.Response<Manifest>> _getManifest({
    @Query('path') String? path,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a file\'s chunk manifest for delta sync',
      operationId: 'getManifest',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["sync"],
      deprecated: false,
    ),
  });

  ///The logged-in user's tags with how many items carry each
  Future<chopper.Response<List<UserTag>>> listTags() {
    generatedMapping.putIfAbsent(UserTag, () => UserTag.fromJsonFactory);

    return _listTags();
  }

  ///The logged-in user's tags with how many items carry each
  @GET(path: '/api/v1/tags')
  Future<chopper.Response<List<UserTag>>> _listTags({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'The logged-in user\'s tags with how many items carry each',
      operationId: 'listTags',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Create a tag; names are unique per user, ignoring case
  Future<chopper.Response<UserTag>> createTag({required TagRequest? body}) {
    generatedMapping.putIfAbsent(UserTag, () => UserTag.fromJsonFactory);

    return _createTag(body: body);
  }

  ///Create a tag; names are unique per user, ignoring case
  @POST(path: '/api/v1/tags', optionalBody: true)
  Future<chopper.Response<UserTag>> _createTag({
    @Body() required TagRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Create a tag; names are unique per user, ignoring case',
      operationId: 'createTag',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Add tags to files, folders and notes; unknown names become new tags
  Future<chopper.Response<TagAssignmentResponse>> assignTags({required TagAssignment? body}) {
    generatedMapping.putIfAbsent(TagAssignmentResponse, () => TagAssignmentResponse.fromJsonFactory);

    return _assignTags(body: body);
  }

  ///Add tags to files, folders and notes; unknown names become new tags
  @POST(path: '/api/v1/tags/assign', optionalBody: true)
  Future<chopper.Response<TagAssignmentResponse>> _assignTags({
    @Body() required TagAssignment? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Add tags to files, folders and notes; unknown names become new tags',
      operationId: 'assignTags',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Remove tags from files, folders and notes
  Future<chopper.Response<TagAssignmentResponse>> unassignTags({required TagAssignment? body}) {
    generatedMapping.putIfAbsent(TagAssignmentResponse, () => TagAssignmentResponse.fromJsonFactory);

    return _unassignTags(body: body);
  }

  ///Remove tags from files, folders and notes
  @POST(path: '/api/v1/tags/unassign', optionalBody: true)
  Future<chopper.Response<TagAssignmentResponse>> _unassignTags({
    @Body() required TagAssignment? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Remove tags from files, folders and notes',
      operationId: 'unassignTags',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Delete the user's tags that no item or own note carries
  Future<chopper.Response<UnusedTagsResponse>> deleteUnusedTags() {
    generatedMapping.putIfAbsent(UnusedTagsResponse, () => UnusedTagsResponse.fromJsonFactory);

    return _deleteUnusedTags();
  }

  ///Delete the user's tags that no item or own note carries
  @DELETE(path: '/api/v1/tags/unused')
  Future<chopper.Response<UnusedTagsResponse>> _deleteUnusedTags({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete the user\'s tags that no item or own note carries',
      operationId: 'deleteUnusedTags',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Delete a tag and remove it from the user's items and own notes
  ///@param tagID
  Future<chopper.Response> deleteTag({required int? tagID}) {
    return _deleteTag(tagID: tagID);
  }

  ///Delete a tag and remove it from the user's items and own notes
  ///@param tagID
  @DELETE(path: '/api/v1/tags/{tagID}')
  Future<chopper.Response> _deleteTag({
    @Path('tagID') required int? tagID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete a tag and remove it from the user\'s items and own notes',
      operationId: 'deleteTag',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Rename or recolor a tag; a rename also rewrites the tag in the user's own notes
  ///@param tagID
  Future<chopper.Response<UserTag>> updateTag({required int? tagID, required TagChange? body}) {
    generatedMapping.putIfAbsent(UserTag, () => UserTag.fromJsonFactory);

    return _updateTag(tagID: tagID, body: body);
  }

  ///Rename or recolor a tag; a rename also rewrites the tag in the user's own notes
  ///@param tagID
  @PATCH(path: '/api/v1/tags/{tagID}', optionalBody: true)
  Future<chopper.Response<UserTag>> _updateTag({
    @Path('tagID') required int? tagID,
    @Body() required TagChange? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Rename or recolor a tag; a rename also rewrites the tag in the user\'s own notes',
      operationId: 'updateTag',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["tags"],
      deprecated: false,
    ),
  });

  ///Delete everything in the trash permanently
  Future<chopper.Response> emptyTrash() {
    return _emptyTrash();
  }

  ///Delete everything in the trash permanently
  @DELETE(path: '/api/v1/trash')
  Future<chopper.Response> _emptyTrash({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete everything in the trash permanently',
      operationId: 'emptyTrash',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///List deleted items, most recent first
  Future<chopper.Response<TrashListing>> listTrash() {
    generatedMapping.putIfAbsent(TrashListing, () => TrashListing.fromJsonFactory);

    return _listTrash();
  }

  ///List deleted items, most recent first
  @GET(path: '/api/v1/trash')
  Future<chopper.Response<TrashListing>> _listTrash({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'List deleted items, most recent first',
      operationId: 'listTrash',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///How long deleted items stay in the trash
  Future<chopper.Response<TrashRetention>> getTrashRetention() {
    generatedMapping.putIfAbsent(TrashRetention, () => TrashRetention.fromJsonFactory);

    return _getTrashRetention();
  }

  ///How long deleted items stay in the trash
  @GET(path: '/api/v1/trash/retention')
  Future<chopper.Response<TrashRetention>> _getTrashRetention({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'How long deleted items stay in the trash',
      operationId: 'getTrashRetention',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///Choose how long deleted items stay in the trash
  Future<chopper.Response<TrashRetention>> setTrashRetention({required TrashPreferences? body}) {
    generatedMapping.putIfAbsent(TrashRetention, () => TrashRetention.fromJsonFactory);

    return _setTrashRetention(body: body);
  }

  ///Choose how long deleted items stay in the trash
  @PUT(path: '/api/v1/trash/retention', optionalBody: true)
  Future<chopper.Response<TrashRetention>> _setTrashRetention({
    @Body() required TrashPreferences? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose how long deleted items stay in the trash',
      operationId: 'setTrashRetention',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///Delete one item in the trash permanently
  ///@param itemID
  Future<chopper.Response> deleteTrashItem({required int? itemID}) {
    return _deleteTrashItem(itemID: itemID);
  }

  ///Delete one item in the trash permanently
  ///@param itemID
  @DELETE(path: '/api/v1/trash/{itemID}')
  Future<chopper.Response> _deleteTrashItem({
    @Path('itemID') required int? itemID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Delete one item in the trash permanently',
      operationId: 'deleteTrashItem',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///Download a deleted item without restoring it; a directory comes as a zip
  ///@param itemID
  Future<chopper.Response<Stream<List<int>>>> downloadTrashItem({required int? itemID}) {
    return _downloadTrashItem(itemID: itemID);
  }

  ///Download a deleted item without restoring it; a directory comes as a zip
  ///@param itemID
  @GET(path: '/api/v1/trash/{itemID}/content')
  Future<chopper.Response<Stream<List<int>>>> _downloadTrashItem({
    @Path('itemID') required int? itemID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Download a deleted item without restoring it; a directory comes as a zip',
      operationId: 'downloadTrashItem',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a deleted image, video or document
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param itemID
  ///@param size Thumbnail width and height in pixels
  Future<chopper.Response<Stream<List<int>>>> previewTrashItem({
    String? v,
    required int? itemID,
    enums.ApiV1TrashItemIDPreviewGetSize? size,
  }) {
    return _previewTrashItem(v: v, itemID: itemID, size: size?.value?.toString());
  }

  ///Get a thumbnail (JPEG, or PNG when it has transparency) of a deleted image, video or document
  ///@param v The hash, or for a preview the previewId, the client expects; when it matches, the response may be cached for good
  ///@param itemID
  ///@param size Thumbnail width and height in pixels
  @GET(path: '/api/v1/trash/{itemID}/preview')
  Future<chopper.Response<Stream<List<int>>>> _previewTrashItem({
    @Query('v') String? v,
    @Path('itemID') required int? itemID,
    @Query('size') String? size,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Get a thumbnail (JPEG, or PNG when it has transparency) of a deleted image, video or document',
      operationId: 'previewTrashItem',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///Put a deleted item back where it was
  ///@param itemID
  Future<chopper.Response<Entry>> restoreTrashItem({required int? itemID, required RestoreRequest? body}) {
    generatedMapping.putIfAbsent(Entry, () => Entry.fromJsonFactory);

    return _restoreTrashItem(itemID: itemID, body: body);
  }

  ///Put a deleted item back where it was
  ///@param itemID
  @POST(path: '/api/v1/trash/{itemID}/restore', optionalBody: true)
  Future<chopper.Response<Entry>> _restoreTrashItem({
    @Path('itemID') required int? itemID,
    @Body() required RestoreRequest? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Put a deleted item back where it was',
      operationId: 'restoreTrashItem',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["trash"],
      deprecated: false,
    ),
  });

  ///A user's icon
  ///@param userID
  ///@param imageID
  Future<chopper.Response<String>> getUserAvatar({required int? userID, required String? imageID}) {
    return _getUserAvatar(userID: userID, imageID: imageID);
  }

  ///A user's icon
  ///@param userID
  ///@param imageID
  @GET(path: '/api/v1/users/{userID}/avatar/{imageID}')
  Future<chopper.Response<String>> _getUserAvatar({
    @Path('userID') required int? userID,
    @Path('imageID') required String? imageID,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'A user\'s icon',
      operationId: 'getUserAvatar',
      consumes: [],
      produces: [],
      security: [],
      tags: ["users"],
      deprecated: false,
    ),
  });

  ///How long earlier versions of files are kept
  Future<chopper.Response<VersionRetention>> getVersionSettings() {
    generatedMapping.putIfAbsent(VersionRetention, () => VersionRetention.fromJsonFactory);

    return _getVersionSettings();
  }

  ///How long earlier versions of files are kept
  @GET(path: '/api/v1/versions/settings')
  Future<chopper.Response<VersionRetention>> _getVersionSettings({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'How long earlier versions of files are kept',
      operationId: 'getVersionSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["versions"],
      deprecated: false,
    ),
  });

  ///Choose how long earlier versions of files are kept, within the server's limits
  Future<chopper.Response<VersionRetention>> setVersionSettings({required VersionPreferences? body}) {
    generatedMapping.putIfAbsent(VersionRetention, () => VersionRetention.fromJsonFactory);

    return _setVersionSettings(body: body);
  }

  ///Choose how long earlier versions of files are kept, within the server's limits
  @PUT(path: '/api/v1/versions/settings', optionalBody: true)
  Future<chopper.Response<VersionRetention>> _setVersionSettings({
    @Body() required VersionPreferences? body,
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Choose how long earlier versions of files are kept, within the server\'s limits',
      operationId: 'setVersionSettings',
      consumes: [],
      produces: [],
      security: ["bearer"],
      tags: ["versions"],
      deprecated: false,
    ),
  });

  ///Health check
  Future<chopper.Response<HealthStatus>> health() {
    generatedMapping.putIfAbsent(HealthStatus, () => HealthStatus.fromJsonFactory);

    return _health();
  }

  ///Health check
  @GET(path: '/healthz')
  Future<chopper.Response<HealthStatus>> _health({
    @chopper.Tag()
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: 'Health check',
      operationId: 'health',
      consumes: [],
      produces: [],
      security: [],
      tags: ["server"],
      deprecated: false,
    ),
  });
}

typedef $JsonFactory<T> = T Function(Map<String, dynamic> json);

class $CustomJsonDecoder {
  $CustomJsonDecoder(this.factories);

  final Map<Type, $JsonFactory> factories;

  dynamic decode<T>(dynamic entity) {
    if (entity is Iterable) {
      return _decodeList<T>(entity);
    }

    if (entity is T) {
      return entity;
    }

    if (isTypeOf<T, Map>()) {
      return entity;
    }

    if (isTypeOf<T, Iterable>()) {
      return entity;
    }

    if (entity is Map<String, dynamic>) {
      return _decodeMap<T>(entity);
    }

    return entity;
  }

  T _decodeMap<T>(Map<String, dynamic> values) {
    final jsonFactory = factories[T];
    if (jsonFactory == null || jsonFactory is! $JsonFactory<T>) {
      return throw "Could not find factory for type $T. Is '$T: $T.fromJsonFactory' included in the CustomJsonDecoder instance creation in bootstrapper.dart?";
    }

    return jsonFactory(values);
  }

  List<T> _decodeList<T>(Iterable values) => values.where((v) => v != null).map<T>((v) => decode<T>(v) as T).toList();
}

class $JsonSerializableConverter extends chopper.JsonConverter {
  @override
  FutureOr<chopper.Response<ResultType>> convertResponse<ResultType, Item>(chopper.Response response) async {
    if (response.bodyString.isEmpty) {
      // In rare cases, when let's say 204 (no content) is returned -
      // we cannot decode the missing json with the result type specified
      return chopper.Response(response.base, null, error: response.error);
    }

    if (ResultType == String) {
      return response.copyWith();
    }

    if (ResultType == DateTime) {
      return response.copyWith(body: DateTime.parse((response.body as String).replaceAll('"', '')) as ResultType);
    }

    final jsonRes = await super.convertResponse(response);
    return jsonRes.copyWith<ResultType>(body: $jsonDecoder.decode<Item>(jsonRes.body) as ResultType);
  }
}

final $jsonDecoder = $CustomJsonDecoder(generatedMapping);
